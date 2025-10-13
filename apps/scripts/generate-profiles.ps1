# ===================================================================
# FILE: generate-profiles.ps1
# PURPOSE: Auto-generate Azure DevOps profiles and README with parameters
# ===================================================================

param(
    [string]$TemplatesPath = "./apps/templates",
    [string]$ProfilesPath = "./apps/profiles",
    [switch]$Force
)

Write-Host ""
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "Azure DevOps Profile Generator" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

# Check templates path
if (-not (Test-Path $TemplatesPath)) {
    Write-Error "Templates path not found: $TemplatesPath"
    exit 1
}

# ====================================================================
# CONFIGURATION
# ====================================================================
$stageOrder = @("build", "linting", "unit-tests", "sca", "publish")
$specialFolders = @("shared", "none", "sca", "publish")

Write-Host "[CONFIG] Stage Order: $($stageOrder -join ' -> ')" -ForegroundColor Cyan

# ====================================================================
# DISCOVER APP TYPES
# ====================================================================
$appTypes = Get-ChildItem -Path $TemplatesPath -Directory | Where-Object {
    $_.Name -notin $specialFolders
} | Select-Object -ExpandProperty Name

# Determine common vs app-specific stages
$commonStages = @()
$appSpecificStages = @()
foreach ($stage in $stageOrder) {
    if (Test-Path (Join-Path $TemplatesPath $stage)) { $commonStages += $stage }
    else { $appSpecificStages += $stage }
}

Write-Host "[AUTO-DISCOVERED]" -ForegroundColor Green
Write-Host "  App Types: $($appTypes -join ', ')" -ForegroundColor Yellow
Write-Host "  App-Specific Stages: $($appSpecificStages -join ', ')" -ForegroundColor Yellow
Write-Host "  Common Stages: $($commonStages -join ', ')" -ForegroundColor Green
Write-Host "  Special Folders: $($specialFolders -join ', ')" -ForegroundColor Magenta
Write-Host ""

# ====================================================================
# HELPER FUNCTIONS
# ====================================================================
function Get-TemplateParameters {
    param([string]$FilePath)
    if (-not (Test-Path $FilePath)) { return @() }

    $params = @()
    $lines = Get-Content $FilePath
    $insideParameters = $false

    foreach ($line in $lines) {
        $trimmed = $line.Trim()
        if ($trimmed -match "^parameters:\s*$") { $insideParameters = $true; continue }
        if ($insideParameters -and $trimmed -match "^(stages:|jobs:|steps:)") { break }

        if ($insideParameters -and $trimmed -match "^- name:\s*(\w+)") {
            $paramName = $Matches[1]
            $params += @{ "name" = $paramName; "type" = "string"; "default" = "" }
        }
        elseif ($insideParameters -and $trimmed -match "^\s*type:\s*(\w+)" -and $params.Count -gt 0) {
            $params[-1]["type"] = $Matches[1]
        }
        elseif ($insideParameters -and $trimmed -match "^\s*default:\s*[""']?([^""']*)[""']?" -and $params.Count -gt 0) {
            $params[-1]["default"] = $Matches[1]
        }
    }
    return $params
}

function Get-AppTemplateStructure {
    param(
        [string]$AppType,
        [string]$TemplatesPath,
        [array]$AppSpecificStages,
        [array]$CommonStages
    )

    $structure = @{}
    $appTypePath = Join-Path $TemplatesPath $AppType
    $nonePath = Join-Path $TemplatesPath "none"

    foreach ($stageName in $stageOrder) {
        $structure[$stageName] = @{ "variants" = @{}; "isCommon" = $false }

        if ($stageName -in $AppSpecificStages) {
            if (Test-Path $appTypePath) {
                $stageFiles = Get-ChildItem -Path $appTypePath -Filter "$stageName-*.yaml" -ErrorAction SilentlyContinue
                foreach ($templateFile in $stageFiles) {
                    if ($templateFile.BaseName -match "^$stageName-(.+)$") {
                        $variantName = $Matches[1]
                        $structure[$stageName]["variants"][$variantName] = $templateFile.FullName
                    }
                }
            }
            # none template fallback
            $noneFile = Join-Path $nonePath "$stageName-none.yaml"
            if (Test-Path $noneFile) { $structure[$stageName]["variants"]["none"] = $noneFile }
        }
        elseif ($stageName -in $CommonStages) {
            $stagePath = Join-Path $TemplatesPath $stageName
            $structure[$stageName]["isCommon"] = $true
            if (Test-Path $stagePath) {
                $stageFiles = Get-ChildItem -Path $stagePath -Filter "$stageName-*.yaml" -ErrorAction SilentlyContinue
                foreach ($templateFile in $stageFiles) {
                    if ($templateFile.BaseName -match "^$stageName-(.+)$") {
                        $variantName = $Matches[1]
                        $structure[$stageName]["variants"][$variantName] = $templateFile.FullName
                    }
                }
            }
        }

        if (-not $structure[$stageName]["variants"].ContainsKey("none")) {
            Write-Host "[WARN] No 'none' template found for $stageName" -ForegroundColor Yellow
        }
    }
    return $structure
}

function Get-RelativePath {
    param([string]$FromPath,[string]$ToPath)
    $fromUri = (New-Object System.Uri ((Resolve-Path $FromPath).Path))
    $toUri = (New-Object System.Uri ((Resolve-Path $ToPath).Path))
    if ($fromUri.Scheme -ne $toUri.Scheme) { return $ToPath }
    $relativeUri = $fromUri.MakeRelativeUri($toUri)
    $relativePath = [System.Uri]::UnescapeDataString($relativeUri.ToString()) -replace '\\','/'
    return $relativePath
}

function Generate-ProfileContent {
    param([string]$AppType,[hashtable]$StageSelection,[hashtable]$AllParameters,[hashtable]$TemplateStructure)
    
    $content = @()
    $content += "# Auto-generated profile for $AppType"
    $content += "# Generated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
    $content += ""

    # Collect parameters
    $usedParameters = @{}
    foreach ($stage in $stageOrder) {
        $variant = $StageSelection[$stage]
        if (-not $variant -or $variant -eq "none") { continue }
        $templatePath = $TemplateStructure[$stage]["variants"][$variant]
        if ($templatePath) {
            $templateParams = Get-TemplateParameters -FilePath $templatePath
            foreach ($param in $templateParams) {
                $usedParameters[$param.name] = $param
            }
        }
    }

    $content += "parameters:"
    if ($usedParameters.Count -gt 0) {
        foreach ($paramName in ($usedParameters.Keys | Sort-Object)) {
            $param = $usedParameters[$paramName]
            $content += "  - name: $paramName"
            $content += "    type: $($param.type)"
            $defaultValue = if (![string]::IsNullOrEmpty($param.default)) { $param.default } else { "" }
            $content += "    default: '$defaultValue'"
        }
    }
    else {
        $content += "  # No parameters required"
    }

    $content += ""
    $content += "stages:"

    $profileDir = Split-Path -Parent (Join-Path $ProfilesPath $AppType)
    foreach ($stage in $stageOrder) {
        $variant = $StageSelection[$stage]
        if (-not $variant -or $variant -eq "none") {
            $noneTemplate = $TemplateStructure[$stage]["variants"]["none"]
            if ($noneTemplate) {
                $templateRelativePath = Get-RelativePath -FromPath $profileDir -ToPath $noneTemplate
                $content += "  - template: ../../$templateRelativePath"
                $content += "    parameters: {}"
            }
        }
        else {
            $templatePath = $TemplateStructure[$stage]["variants"][$variant]
            if ($templatePath) {
                $templateRelativePath = Get-RelativePath -FromPath $profileDir -ToPath $templatePath
                $content += "  - template: ../../$templateRelativePath"
                $templateParams = Get-TemplateParameters -FilePath $templatePath
                if ($templateParams.Count -gt 0) {
                    $content += "    parameters:"
                    foreach ($p in $templateParams) {
                        $content += "      $($p.name): `${{ parameters.$($p.name) }}"

                    }
                }
                else { $content += "    parameters: {}" }
            }
        }
    }

    return ($content -join "`n")
}

function Generate-ProfileReadme {
    param(
        [string]$ProfilesRoot,
        [string]$TemplatesRoot
    )

    Write-Host "Generating README.md for all profiles..." -ForegroundColor Cyan

    $readmePath = Join-Path $ProfilesRoot "README.md"
    $markdown = @()
    $markdown += "# Azure DevOps Pipeline Profiles"
    $markdown += ""
    $markdown += "This file is **auto-generated** by `generate-profiles.ps1`. Do not edit manually."
    $markdown += ""
    $markdown += "Each profile combines **build**, **linting**, **unit-test**, **SCA**, and **publish** stages using templates from `apps/templates/`."
    $markdown += ""
    $markdown += '| Profile | Build | Linting | Unit Tests | SCA | Publish | Parameters |'
    $markdown += '|---------|-------|---------|------------|-----|--------|------------|'

    Get-ChildItem -Directory $ProfilesRoot | ForEach-Object {
        $appTypeDir = $_.FullName
        if (-not (Test-Path $appTypeDir) -or -not (Get-ChildItem $appTypeDir -Filter "*.yaml")) {
            Write-Host "Skipping empty or invalid directory: $appTypeDir" -ForegroundColor Yellow
            return
        }

        Get-ChildItem -Path $appTypeDir -Filter "*.yaml" | ForEach-Object {
            $profileFile = $_.FullName
            $profileName = $_.Name

            # Initialize default values
            $build = "-"
            $lint = "-"
            $unit = "-"
            $sca = "-"
            $publish = "-"
            $params = @()

            $content = Get-Content $profileFile -Raw
            $referencedTemplates = @()

            foreach ($line in $content -split "`n") {
                if ($line -match "template:\s*\.\./\.\./templates/(.+?\.yaml)") {
                    $templateRel = $matches[1]
                    $referencedTemplates += (Join-Path $TemplatesRoot $templateRel)

                    if ($templateRel -match "build-") { $build = "dotnet" }
                    elseif ($templateRel -match "linting-") { $lint = "Linting" }
                    elseif ($templateRel -match "unit-tests-") { $unit = "UnitTests" }
                    elseif ($templateRel -match "sca-") { $sca = "SCA" }
                    elseif ($templateRel -match "publish-") { $publish = "Publish" }
                    elseif ($templateRel -match "none/") {
                        if ($templateRel -match "build-") { $build = "none" }
                        elseif ($templateRel -match "linting-") { $lint = "none" }
                        elseif ($templateRel -match "unit-tests-") { $unit = "none" }
                        elseif ($templateRel -match "sca-") { $sca = "none" }
                        elseif ($templateRel -match "publish-") { $publish = "none" }
                    }
                }
            }

            # Collect parameters from all templates
            foreach ($tmpl in $referencedTemplates) {
                $tmplParams = Get-TemplateParameters -filePath $tmpl
                if ($tmplParams.Count -gt 0) {
                    $params += $tmplParams | ForEach-Object { $_.name }
                }
            }

            $params = $params | Sort-Object -Unique
            $paramsStr = if ($params.Count -gt 0) { $params -join ", " } else { "-" }

            # Append Markdown row
            $markdown += ("| {0}/{1} | {2} | {3} | {4} | {5} | {6} | {7} |" -f `
                $_.Parent.Name, $profileName, $build, $lint, $unit, $sca, $publish, $paramsStr)
        }
    }

    $markdown += ""
    $markdown += "> Last updated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
    $markdown += ""

    # =========================
    # Add sample usage for app team
    # =========================
    $markdown += "## Sample Usage by Application Team"
    $markdown += ""
    $markdown += "_Notes:_"
    $markdown += "- 'dotnet' => Build stage"
    $markdown += "- 'Linting' => Linting stage"
    $markdown += "- 'none' => Stage skipped"
    $markdown += "- All parameters defined in the profile YAML are available to override."
    $markdown += ""
    $markdown += '```yaml'
    $markdown += 'resources:'
    $markdown += '  repositories:'
    $markdown += '    - repository: templates'
    $markdown += '      type: git'
    $markdown += '      name: Base Foundation/CICD-Templates'
    $markdown += '      ref: refs/heads/main'
    $markdown += ''
    $markdown += 'extends:'
    $markdown += '  template: apps/profiles/dotnet/dotnet-none-Linting-none-none.yaml@templates'
    $markdown += ''
    $markdown += '  parameters:'
    $markdown += "    applicationFolder: 'Services/Basket/BasketApi'"
    $markdown += "    dotnetVersion: '8.0.x'"
    $markdown += '```'

    Set-Content -Path $readmePath -Value ($markdown -join "`n") -Encoding UTF8
    Write-Host "README.md successfully generated at $readmePath" -ForegroundColor Green
}

# ====================================================================
# MAIN EXECUTION
# ====================================================================
if (-not (Test-Path $ProfilesPath)) { New-Item -ItemType Directory -Path $ProfilesPath -Force | Out-Null }

$totalGenerated = 0

foreach ($appType in $appTypes) {
    Write-Host "Processing $appType..." -ForegroundColor Cyan

    $templateStructure = Get-AppTemplateStructure -AppType $appType -TemplatesPath $TemplatesPath -AppSpecificStages $appSpecificStages -CommonStages $commonStages

    # Prepare stage options
    $stageOptions = @{}
    foreach ($stage in $stageOrder) {
        $options = @("none") + ($templateStructure[$stage]["variants"].Keys | Where-Object { $_ -ne "none" })
        $stageOptions[$stage] = $options
    }

    $appProfilePath = Join-Path $ProfilesPath $appType
    if (-not (Test-Path $appProfilePath)) { New-Item -ItemType Directory -Path $appProfilePath -Force | Out-Null }

    $profileCount = 0

    # Recursive function to generate all profile combinations
    function Generate-Combinations {
        param([int]$StageIndex, [hashtable]$CurrentSelection)

        if ($StageIndex -ge $stageOrder.Count) {
            $profileCount++
            $nameParts = @($appType)
            foreach ($stage in $stageOrder) {
                $variant = $CurrentSelection[$stage]

                if ($variant -eq "none") { 
                    $nameParts += "none" 
                }
                elseif ($variant -eq $stage) { 
                    $nameParts += $stage 
                }
                else { 
                    # Only append variant if it's different from stage
                    $nameParts += $variant 
                }
            }

            $fileName = ($nameParts -join "-") + ".yaml"
            $filePath = Join-Path $appProfilePath $fileName
            if ((Test-Path $filePath) -and -not $Force) { return }

            $profileContent = Generate-ProfileContent -AppType $appType -StageSelection $CurrentSelection -AllParameters @{} -TemplateStructure $templateStructure
            [System.IO.File]::WriteAllText($filePath, $profileContent, (New-Object System.Text.UTF8Encoding $false))
            return
        }

        $currentStage = $stageOrder[$StageIndex]
        foreach ($option in $stageOptions[$currentStage]) {
            $newSelection = $CurrentSelection.Clone()
            $newSelection[$currentStage] = $option
            Generate-Combinations -StageIndex ($StageIndex + 1) -CurrentSelection $newSelection
        }
    }

    # Start generating combinations from first stage
    Generate-Combinations -StageIndex 0 -CurrentSelection @{}

    $totalGenerated += $profileCount
}

# Generate README
Generate-ProfileReadme -ProfilesRoot $ProfilesPath -TemplatesRoot $TemplatesPath

Write-Host "Total profiles generated: $totalGenerated" -ForegroundColor Green
Write-Host "All done!" -ForegroundColor Cyan
