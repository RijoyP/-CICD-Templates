# ======================================================================
# FILE: scripts/generate-profiles.ps1
# DESCRIPTION: Fully dynamic Azure DevOps profile generator
#              Auto-discovers templates, stages, parameters, and generates profiles + README
# ======================================================================

param(
    [string]$TemplatesPath = "./apps/templates",
    [string]$ProfilesPath  = "./apps/profiles",
    [switch]$Force
)

Write-Host "`n=========================================" -ForegroundColor Cyan
Write-Host "Azure DevOps Profile Generator" -ForegroundColor Cyan
Write-Host "=========================================`n" -ForegroundColor Cyan

# Verify templates path
if (-not (Test-Path $TemplatesPath)) {
    Write-Error "Templates path not found: $TemplatesPath"
    exit 1
}

# =========================
# CONFIGURATION
# =========================
$stageOrder = @("build", "linting", "unit-tests", "sca", "publish")
$specialFolders = @("shared", "none", "sca", "publish")

# Discover app types
$appTypes = Get-ChildItem -Path $TemplatesPath -Directory | Where-Object { $_.Name -notin $specialFolders } | Select-Object -ExpandProperty Name

# Detect common vs app-specific stages
$commonStages = @()
$appSpecificStages = @()
foreach ($stage in $stageOrder) {
    $stageFolderPath = Join-Path $TemplatesPath $stage
    if (Test-Path $stageFolderPath) { $commonStages += $stage } else { $appSpecificStages += $stage }
}

Write-Host "[AUTO-DISCOVERED]" -ForegroundColor Green
Write-Host "  App Types: $($appTypes -join ', ')" -ForegroundColor Yellow
Write-Host "  App-Specific Stages: $($appSpecificStages -join ', ')" -ForegroundColor Yellow
Write-Host "  Common Stages: $($commonStages -join ', ')" -ForegroundColor Green
Write-Host "  Special Folders: $($specialFolders -join ', ')" -ForegroundColor Magenta
Write-Host ""

# =========================
# HELPER FUNCTIONS
# =========================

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
        if ($insideParameters -and $trimmed -match "^- name:\s*(\w+)") { $params += @{ "name"=$Matches[1]; "type"="string"; "default"="" } }
        elseif ($insideParameters -and $trimmed -match "^\s*type:\s*(\w+)" -and $params.Count -gt 0) { $params[-1]["type"] = $Matches[1] }
        elseif ($insideParameters -and $trimmed -match "^\s*default:\s*['""]?([^'""]*)['""]?" -and $params.Count -gt 0) { $params[-1]["default"] = $Matches[1] }
    }
    return $params
}

function Get-AppTemplateStructure {
    param([string]$AppType, [string]$TemplatesPath, [array]$AppSpecificStages, [array]$CommonStages)
    $structure = @{}
    $appTypePath = Join-Path $TemplatesPath $AppType
    $nonePath = Join-Path $TemplatesPath "none"
    Write-Host "  Discovering templates for: $AppType" -ForegroundColor Yellow

    foreach ($stage in $stageOrder) {
        $structure[$stage] = @{ "variants"=@{}; "isCommon"=$false }

        if ($stage -in $AppSpecificStages) {
            $stageFiles = Get-ChildItem -Path $appTypePath -Filter "$stage-*.yaml" -ErrorAction SilentlyContinue
            foreach ($file in $stageFiles) {
                if ($file.BaseName -match "^$stage-(.+)$") { $structure[$stage]["variants"][$Matches[1]] = $file.FullName }
            }

            $noneFile = Join-Path $nonePath "$stage-none.yaml"
            if (Test-Path $noneFile) { $structure[$stage]["variants"]["none"] = $noneFile }

        } elseif ($stage -in $CommonStages) {
            $structure[$stage]["isCommon"] = $true
            $stagePath = Join-Path $TemplatesPath $stage
            $stageFiles = Get-ChildItem -Path $stagePath -Filter "$stage-*.yaml" -ErrorAction SilentlyContinue
            foreach ($file in $stageFiles) { if ($file.BaseName -match "^$stage-(.+)$") { $structure[$stage]["variants"][$Matches[1]] = $file.FullName } }
        }

        if (-not $structure[$stage]["variants"].ContainsKey("none")) {
            Write-Host "    [WARN] Missing 'none' template for $stage" -ForegroundColor Yellow
        }
    }

    return $structure
}

function Get-RelativePath {
    param([string]$FromPath, [string]$ToPath)
    $fromUri = (New-Object System.Uri ((Resolve-Path $FromPath).Path))
    $toUri = (New-Object System.Uri ((Resolve-Path $ToPath).Path))
    if ($fromUri.Scheme -ne $toUri.Scheme) { return $ToPath }
    $relativeUri = $fromUri.MakeRelativeUri($toUri)
    return [System.Uri]::UnescapeDataString($relativeUri.ToString()) -replace '\\','/'
}

function Generate-ProfileContent {
    param([string]$AppType, [hashtable]$StageSelection, [hashtable]$AllParameters, [hashtable]$TemplateStructure)

    $content = @()
    $enabledDesc = @()
    foreach ($stage in $stageOrder) {
        $variant = $StageSelection[$stage]
        if ($variant -and $variant -ne "none") {
            if ($variant -eq $AppType -or $variant -eq $stage) { $enabledDesc += $stage }
            elseif ($variant -eq "all") { $enabledDesc += "$stage(all)" }
            else { $enabledDesc += "$stage($variant)" }
        }
    }

    $description = if ($enabledDesc.Count -gt 0) { $enabledDesc -join ", " } else { "none" }
    $content += "# Auto-generated profile for $AppType"
    $content += "# Stages: $description"
    $content += "# Generated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')`n"

    $usedParameters = @{}
    foreach ($stage in $stageOrder) {
        $variant = $StageSelection[$stage]
        if (-not $variant -or $variant -eq "none") { continue }
        $templatePath = $TemplateStructure[$stage]["variants"][$variant]
        if ($templatePath) {
            $params = Get-TemplateParameters -FilePath $templatePath
            foreach ($p in $params) { $usedParameters[$p.name] = $p }
        }
    }

    $content += "parameters:"
    if ($usedParameters.Count -gt 0) {
        foreach ($paramName in ($usedParameters.Keys | Sort-Object)) {
            $p = $usedParameters[$paramName]
            $defaultValue = if (![string]::IsNullOrEmpty($p.default)) { $p.default } else { "" }
            $content += "  - name: $($p.name)"
            $content += "    type: $($p.type)"
            $content += "    default: '$defaultValue'"
        }
    } else { $content += "  # No parameters required for this profile" }

    $content += "`nstages:"
    $profileDir = Split-Path -Parent (Join-Path $ProfilesPath $AppType)
    foreach ($stage in $stageOrder) {
        $variant = $StageSelection[$stage]
        if (-not $variant -or $variant -eq "none") { $variant="none" }
        $templatePath = $TemplateStructure[$stage]["variants"][$variant]
        if ($templatePath) {
            $relPath = Get-RelativePath -FromPath $profileDir -ToPath $templatePath
            $content += "  - template: ../../$relPath"
            $params = Get-TemplateParameters -FilePath $templatePath
            if ($params.Count -gt 0) {
                $content += "    parameters:"
                foreach ($p in $params) { $content += "      $($p.name): `${{ parameters.$($p.name) }}" }
            } else { $content += "    parameters: {}" }
        }
    }

    return ($content -join "`n")
}

function Generate-ProfileReadme {
    param([string]$ProfilesRoot, [string]$TemplatesRoot)

    $readmePath = Join-Path $ProfilesRoot "README.md"
    $markdown = @()
    $markdown += "# 🧭 Azure DevOps Pipeline Profiles`n"
    $markdown += "This file is **auto-generated** by `generate-profiles.ps1`. Do not edit manually.`n"
    $markdown += "| Profile | Build | Linting | Unit Tests | SCA | Publish | Parameters |"
    $markdown += "|---------|-------|---------|------------|-----|--------|------------|"

    Get-ChildItem -Directory $ProfilesRoot | ForEach-Object {
        $appType = $_.Name
        Get-ChildItem -Path $_.FullName -Filter "*.yaml" | ForEach-Object {
            $profileName = $_.Name
            $build="-"; $lint="-"; $unit="-"; $sca="-"; $publish="-"; $params=@()
            $content = Get-Content $_.FullName -Raw
            foreach ($line in $content -split "`n") {
                if ($line -match "template: \.\./\.\./templates/(.+?\.yaml)") {
                    $templateRel = $Matches[1]
                    if ($templateRel -match "build-") { $build=$templateRel }
                    elseif ($templateRel -match "linting-") { $lint=$templateRel }
                    elseif ($templateRel -match "unit-tests-") { $unit=$templateRel }
                    elseif ($templateRel -match "sca-") { $sca=$templateRel }
                    elseif ($templateRel -match "publish-") { $publish=$templateRel }
                }
            }
            $paramsStr = if ($params.Count -gt 0) { $params -join ", " } else { "-" }
            $markdown += ("| {0}/{1} | {2} | {3} | {4} | {5} | {6} | {7} |" -f $appType,$profileName,$build,$lint,$unit,$sca,$publish,$paramsStr)
        }
    }

    $markdown += "`n> Last updated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
    Set-Content -Path $readmePath -Value ($markdown -join "`n") -Encoding UTF8
    Write-Host "✅ README.md generated at $readmePath" -ForegroundColor Green
}

# =========================
# MAIN EXECUTION
# =========================

if (-not (Test-Path $ProfilesPath)) { New-Item -ItemType Directory -Path $ProfilesPath -Force | Out-Null }
$totalGenerated = 0

foreach ($appType in $appTypes) {
    Write-Host "`n=========================================" -ForegroundColor Cyan
    Write-Host "Processing: $appType" -ForegroundColor Cyan
    Write-Host "=========================================" -ForegroundColor Cyan

    $templateStructure = Get-AppTemplateStructure -AppType $appType -TemplatesPath $TemplatesPath -AppSpecificStages $appSpecificStages -CommonStages $commonStages

    # Collect parameters
    $allParameters = @{}
    foreach ($stage in $stageOrder) {
        foreach ($variant in $templateStructure[$stage]["variants"].Keys) {
            if ($variant -eq "none") { continue }
            $tmplPath = $templateStructure[$stage]["variants"][$variant]
            foreach ($p in Get-TemplateParameters -FilePath $tmplPath) {
                $key = "$stage-$variant-$($p.name)"
                if (-not $allParameters.ContainsKey($key)) { $allParameters[$key] = @{ "name"=$p.name; "type"=$p.type; "default"=$p.default; "stage"=$stage; "variant"=$variant } }
            }
        }
    }

    # Stage options
    $stageOptions = @{}
    foreach ($stage in $stageOrder) { $stageOptions[$stage] = @("none") + ($templateStructure[$stage]["variants"].Keys | Where-Object { $_ -ne "none" }) }

    # Profile path
    $appProfilePath = Join-Path $ProfilesPath $appType
    if (-not (Test-Path $appProfilePath)) { New-Item -ItemType Directory -Path $appProfilePath -Force | Out-Null }
    $profileCount = 0

    function Generate-Combinations {
        param([int]$StageIndex, [hashtable]$CurrentSelection)
        if ($StageIndex -ge $stageOrder.Count) {
            $global:profileCount++
            $nameParts = @($appType)
            foreach ($stage in $stageOrder) {
                $variant = $CurrentSelection[$stage]
                if ($variant -eq "none") { $nameParts += "none" }
                elseif ($variant -eq $appType -or $variant -eq $stage) { $nameParts += $stage }
                elseif ($variant -eq "all") { $nameParts += "all" }
                else { $nameParts += $variant }
            }
            $fileName = ($nameParts -join "-") + ".yaml"
            $filePath = Join-Path $appProfilePath $fileName
            if ((Test-Path $filePath) -and -not $Force) { return }
            $profileContent = Generate-ProfileContent -AppType $appType -StageSelection $CurrentSelection -AllParameters $allParameters -TemplateStructure $templateStructure
            [System.IO.File]::WriteAllText($filePath, $profileContent, (New-Object System.Text.UTF8Encoding $false))
            return
        }

        $stage = $stageOrder[$StageIndex]
        foreach ($option in $stageOptions[$stage]) {
            $newSelection = $CurrentSelection.Clone()
            $newSelection[$stage] = $option
            Generate-Combinations -StageIndex ($StageIndex + 1) -CurrentSelection $newSelection
        }
    }

    Generate-Combinations -StageIndex 0 -CurrentSelection @{}
    Write-Host "[COMPLETE] Generated $profileCount profiles for $appType" -ForegroundColor Green
    $totalGenerated += $profileCount
}

Write-Host "`n=========================================" -ForegroundColor Cyan
Write-Host "Generation Complete! Total profiles generated: $totalGenerated" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Cyan

# Generate README
Generate-ProfileReadme -ProfilesRoot $ProfilesPath -TemplatesRoot $TemplatesPath
