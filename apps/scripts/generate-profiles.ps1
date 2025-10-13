# ==============================================================================
# FILE: scripts/generate-profiles.ps1
# ==============================================================================
# Fully dynamic Azure DevOps profile generator with automatic stage discovery
# ==============================================================================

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

if (-not (Test-Path $TemplatesPath)) {
    Write-Error "Templates path not found: $TemplatesPath"
    exit 1
}

# ====================================================================
# Configuration
# ====================================================================
$stageOrder = @("build", "linting", "unit-tests", "sca", "publish")
$specialFolders = @("shared", "none", "sca", "publish")

Write-Host "[CONFIG] Stage Order: $($stageOrder -join ' -> ')" -ForegroundColor Cyan

# ====================================================================
# Discover app types
# ====================================================================
$appTypes = Get-ChildItem -Path $TemplatesPath -Directory | Where-Object {
    $_.Name -notin $specialFolders
} | Select-Object -ExpandProperty Name

# Determine common vs app-specific stages
$commonStages = @()
$appSpecificStages = @()

foreach ($stage in $stageOrder) {
    if (Test-Path (Join-Path $TemplatesPath $stage)) {
        $commonStages += $stage
    } else {
        $appSpecificStages += $stage
    }
}

Write-Host "[AUTO-DISCOVERED]" -ForegroundColor Green
Write-Host "  App Types: $($appTypes -join ', ')" -ForegroundColor Yellow
Write-Host "  App-Specific Stages: $($appSpecificStages -join ', ')" -ForegroundColor Yellow
Write-Host "  Common Stages: $($commonStages -join ', ')" -ForegroundColor Green
Write-Host "  Special Folders: $($specialFolders -join ', ')" -ForegroundColor Magenta
Write-Host ""

# ====================================================================
# Helper Functions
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
            $params += @{ name = $Matches[1]; type = "string"; default = "" }
        }
        elseif ($insideParameters -and $trimmed -match "^\s*type:\s*(\w+)" -and $params.Count -gt 0) {
            $params[-1].type = $Matches[1]
        }
        elseif ($insideParameters -and $trimmed -match "^\s*default:\s*[""']?([^""']*)[""']?" -and $params.Count -gt 0) {
            $params[-1].default = $Matches[1]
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
    $appPath = Join-Path $TemplatesPath $AppType
    $nonePath = Join-Path $TemplatesPath "none"

    Write-Host "  Discovering templates for: $AppType" -ForegroundColor Yellow

    foreach ($stage in $stageOrder) {
        $structure[$stage] = @{ variants = @{}; isCommon = $false }

        if ($stage -in $AppSpecificStages) {
            if (Test-Path $appPath) {
                Get-ChildItem -Path $appPath -Filter "$stage-*.yaml" | ForEach-Object {
                    if ($_.BaseName -match "^$stage-(.+)$") {
                        $structure[$stage].variants[$Matches[1]] = $_.FullName
                    }
                }
            }
            $noneFile = Join-Path $nonePath "$stage-none.yaml"
            if (Test-Path $noneFile) { $structure[$stage].variants["none"] = $noneFile }
        }
        elseif ($stage -in $CommonStages) {
            $stageFolder = Join-Path $TemplatesPath $stage
            $structure[$stage].isCommon = $true
            if (Test-Path $stageFolder) {
                Get-ChildItem -Path $stageFolder -Filter "$stage-*.yaml" | ForEach-Object {
                    if ($_.BaseName -match "^$stage-(.+)$") { $structure[$stage].variants[$Matches[1]] = $_.FullName }
                }
            }
        }
    }
    return $structure
}

function Get-RelativePath {
    param([string]$FromPath, [string]$ToPath)
    $fromUri = (New-Object System.Uri ((Resolve-Path $FromPath).Path))
    $toUri = (New-Object System.Uri ((Resolve-Path $ToPath).Path))
    if ($fromUri.Scheme -ne $toUri.Scheme) { return $ToPath }
    $rel = $fromUri.MakeRelativeUri($toUri)
    return [System.Uri]::UnescapeDataString($rel.ToString()) -replace '\\', '/'
}

function Generate-ProfileContent {
    param(
        [string]$AppType,
        [hashtable]$StageSelection,
        [hashtable]$AllParameters,
        [hashtable]$TemplateStructure
    )

    $content = @()
    $content += "# Auto-generated profile for $AppType"
    $content += "# Stages: " + (($StageSelection.Values | Where-Object { $_ -ne "none" }) -join ", ")
    $content += "# Generated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
    $content += ""

    # Parameters
    $usedParameters = @{}
    foreach ($stage in $stageOrder) {
        $variant = $StageSelection[$stage]
        if ($variant -and $variant -ne "none") {
            $templatePath = $TemplateStructure[$stage].variants[$variant]
            if ($templatePath) {
                foreach ($p in Get-TemplateParameters $templatePath) {
                    $usedParameters[$p.name] = $p
                }
            }
        }
    }

    $content += "parameters:"
    if ($usedParameters.Count -gt 0) {
        foreach ($p in ($usedParameters.Values | Sort-Object name)) {
            $content += "  - name: $($p.name)"
            $content += "    type: $($p.type)"
            $defaultValue = if (![string]::IsNullOrEmpty($p.default)) { $p.default } else { "" }
            $content += "    default: '$defaultValue'"
        }
    } else {
        $content += "  # No parameters required"
    }

    # Stages section
    $profileDir = Split-Path -Parent (Join-Path $ProfilesPath $AppType)
    $content += "stages:"
    foreach ($stage in $stageOrder) {
        $variant = $StageSelection[$stage]
        $templatePath = $TemplateStructure[$stage].variants[$variant] 
        if (-not $templatePath) { $templatePath = $TemplateStructure[$stage].variants["none"] }
        $relPath = Get-RelativePath -FromPath $profileDir -ToPath $templatePath
        $content += "  - template: ../../$relPath"
        $templateParams = Get-TemplateParameters $templatePath
        if ($templateParams.Count -gt 0) {
            $content += "    parameters:"
            foreach ($p in $templateParams) {
                $content += "      $($p.name): `${{ parameters.$($p.name) }}"
            }
        } else {
            $content += "    parameters: {}"
        }
    }

    return ($content -join "`n")
}

function Generate-ProfileReadme {
    param([string]$ProfilesRoot, [string]$TemplatesRoot)

    Write-Host "📘 Generating README.md..." -ForegroundColor Cyan
    $readmePath = Join-Path $ProfilesRoot "README.md"
    $markdown = @()
    $markdown += "# 🧭 Azure DevOps Pipeline Profiles"
    $markdown += ""
    $markdown += "This file is **auto-generated**. Do not edit manually."
    $markdown += ""
    $markdown += '| Profile | Build | Linting | Unit Tests | SCA | Publish | Parameters |'
    $markdown += '|---------|-------|---------|------------|-----|--------|------------|'

    Get-ChildItem -Directory $ProfilesRoot | ForEach-Object {
        $appType = $_.Name
        Get-ChildItem -Path $_.FullName -Filter "*.yaml" | ForEach-Object {
            $profileFile = $_.FullName
            $profileName = $_.Name
            $build=$lint=$unit=$sca=$publish="-"
            $params=@()
            $content = Get-Content $profileFile -Raw
            foreach ($line in $content -split "`n") {
                if ($line -match "template:\s*\.\./\.\./templates/(.+?\.yaml)") {
                    $t=$Matches[1]
                    if ($t -match "build-") { $build=$t }
                    elseif ($t -match "linting-") { $lint=$t }
                    elseif ($t -match "unit-tests-") { $unit=$t }
                    elseif ($t -match "sca-") { $sca=$t }
                    elseif ($t -match "publish-") { $publish=$t }
                    if ($t -match "none/") {
                        if ($t -match "build-") { $build="none" }
                        elseif ($t -match "linting-") { $lint="none" }
                        elseif ($t -match "unit-tests-") { $unit="none" }
                        elseif ($t -match "sca-") { $sca="none" }
                        elseif ($t -match "publish-") { $publish="none" }
                    }
                }
            }
            Set-Variable -Name "params" -Value ($params | Sort-Object -Unique)
            $paramsStr = if ($params.Count -gt 0) { $params -join ", " } else { "-" }
            $markdown += ("| {0}/{1} | {2} | {3} | {4} | {5} | {6} | {7} |" -f $appType, $profileName, $build, $lint, $unit, $sca, $publish, $paramsStr)
        }
    }

    $markdown += ""
    $markdown += "> Last updated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
    $markdown += ""
    Set-Content -Path $readmePath -Value ($markdown -join "`n") -Encoding UTF8
    Write-Host "✅ README.md generated at $readmePath" -ForegroundColor Green
}

# ====================================================================
# Main Execution
# ====================================================================
if (-not (Test-Path $ProfilesPath)) { New-Item -ItemType Directory -Path $ProfilesPath -Force | Out-Null }

$totalGenerated = 0

foreach ($appType in $appTypes) {
    Write-Host "=========================================" -ForegroundColor Cyan
    Write-Host "Processing: $appType" -ForegroundColor Cyan
    Write-Host "=========================================" -ForegroundColor Cyan

    $templateStructure = Get-AppTemplateStructure -AppType $appType -TemplatesPath $TemplatesPath -AppSpecificStages $appSpecificStages -CommonStages $commonStages

    # Collect all parameters
    $allParameters = @{}
    foreach ($stage in $stageOrder) {
        foreach ($variant in $templateStructure[$stage].variants.Keys) {
            if ($variant -eq "none") { continue }
            foreach ($p in Get-TemplateParameters $templateStructure[$stage].variants[$variant]) {
                $key = "$stage-$variant-$($p.name)"
                if (-not $allParameters.ContainsKey($key)) {
                    $allParameters[$key] = @{ name=$p.name; type=$p.type; default=$p.default; stage=$stage; variant=$variant }
                }
            }
        }
    }

    # Stage options
    $stageOptions = @{}
    foreach ($stage in $stageOrder) {
        $options = @("none")
        $options += ($templateStructure[$stage].variants.Keys | Where-Object { $_ -ne "none" })
        $stageOptions[$stage] = $options
    }

    # Generate profiles recursively
    $appProfilePath = Join-Path $ProfilesPath $appType
    if (-not (Test-Path $appProfilePath)) { New-Item -ItemType Directory -Path $appProfilePath -Force | Out-Null }
    $profileCount = 0

    function Generate-Combinations {
        param([int]$StageIndex, [hashtable]$CurrentSelection)
        if ($StageIndex -ge $stageOrder.Count) {
            $script:profileCount++
            $nameParts = @($appType)
            foreach ($stage in $stageOrder) {
                $v = $CurrentSelection[$stage]
                if ($v -eq "none") { $nameParts += "none" }
                elseif ($v -eq $appType -or $v -eq $stage) { $nameParts += $stage }
                else { $nameParts += $v }
            }
            $fileName = ($nameParts -join "-") + ".yaml"
            $filePath = Join-Path $appProfilePath $fileName
            if ((Test-Path $filePath) -and -not $Force) { return }
            $content = Generate-ProfileContent -AppType $appType -StageSelection $CurrentSelection -AllParameters $allParameters -TemplateStructure $templateStructure
            [System.IO.File]::WriteAllText($filePath, $content, (New-Object System.Text.UTF8Encoding $false))
            return
        }

        $currentStage = $stageOrder[$StageIndex]
        foreach ($option in $stageOptions[$currentStage]) {
            $newSelection = $CurrentSelection.Clone()
            $newSelection[$currentStage] = $option
            Generate-Combinations -StageIndex ($StageIndex + 1) -CurrentSelection $newSelection
        }
    }

    Generate-Combinations -StageIndex 0 -CurrentSelection @{}
    Write-Host "  [COMPLETE] Generated $profileCount profiles for $appType" -ForegroundColor Green
    $totalGenerated += $profileCount
}

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "Generation Complete!" -ForegroundColor Green
Write-Host "Total profiles generated: $totalGenerated" -ForegroundColor Green
Write-Host ""

# Generate README
$ProfilesRoot = (Resolve-Path $ProfilesPath).Path
$TemplatesRoot = (Resolve-Path $TemplatesPath).Path
Generate-ProfileReadme -ProfilesRoot $ProfilesRoot -TemplatesRoot $TemplatesRoot
