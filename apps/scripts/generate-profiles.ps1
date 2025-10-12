# ==============================================================================
# FILE: scripts/generate-profiles.ps1
# PURPOSE: Fully automatic Azure DevOps profile generator with README auto-update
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

# ============================================================================
# CONFIGURATION
# ============================================================================
$stageOrder = @("build", "linting", "unit-tests", "sca", "publish")
$specialFolders = @("shared", "none", "sca", "publish")

Write-Host "[CONFIG] Stage Order: $($stageOrder -join ' -> ')" -ForegroundColor Cyan
Write-Host ""

# ============================================================================
# DISCOVERY
# ============================================================================
$appTypes = Get-ChildItem -Path $TemplatesPath -Directory | Where-Object { $_.Name -notin $specialFolders } | Select-Object -ExpandProperty Name

$commonStages = @()
$appSpecificStages = @()

foreach ($stage in $stageOrder) {
    $stageFolderPath = Join-Path $TemplatesPath $stage
    if (Test-Path $stageFolderPath) { $commonStages += $stage }
    else { $appSpecificStages += $stage }
}

Write-Host "[AUTO-DISCOVERED]" -ForegroundColor Green
Write-Host " App Types: $($appTypes -join ', ')" -ForegroundColor Yellow
Write-Host " App-Specific Stages: $($appSpecificStages -join ', ')" -ForegroundColor Yellow
Write-Host " Common Stages: $($commonStages -join ', ')" -ForegroundColor Green
Write-Host ""

# ============================================================================
# HELPER FUNCTIONS
# ============================================================================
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

        if ($insideParameters -and $trimmed -match "^-\s*name:\s*(\w+)") {
            $params += @{ "name" = $Matches[1]; "type" = "string"; "default" = "" }
        } elseif ($insideParameters -and $trimmed -match "^\s*type:\s*(\w+)" -and $params.Count -gt 0) {
            $params[-1]["type"] = $Matches[1]
        } elseif ($insideParameters -and $trimmed -match "^\s*default:\s*[""']?([^""']*)[""']?" -and $params.Count -gt 0) {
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

    Write-Host " Discovering templates for: $AppType" -ForegroundColor Yellow
    foreach ($stageName in $stageOrder) {
        $structure[$stageName] = @{ "variants" = @{}; "isCommon" = $false }

        if ($stageName -in $AppSpecificStages) {
            if (Test-Path $appTypePath) {
                $stageFiles = Get-ChildItem -Path $appTypePath -Filter "$stageName-*.yaml"
                foreach ($templateFile in $stageFiles) {
                    if ($templateFile.BaseName -match "^$stageName-(.+)$") {
                        $variantName = $Matches[1]
                        $structure[$stageName]["variants"][$variantName] = $templateFile.FullName
                    }
                }
            }
            $noneFile = Join-Path $nonePath "$stageName-none.yaml"
            if (Test-Path $noneFile) { $structure[$stageName]["variants"]["none"] = $noneFile }
        }
        elseif ($stageName -in $CommonStages) {
            $stagePath = Join-Path $TemplatesPath $stageName
            if (Test-Path $stagePath) {
                $stageFiles = Get-ChildItem -Path $stagePath -Filter "$stageName-*.yaml"
                foreach ($templateFile in $stageFiles) {
                    if ($templateFile.BaseName -match "^$stageName-(.+)$") {
                        $variantName = $Matches[1]
                        $structure[$stageName]["variants"][$variantName] = $templateFile.FullName
                    }
                }
            }
        }
    }
    return $structure
}

function Generate-ProfileContent {
    param(
        [string]$AppType,
        [hashtable]$StageSelection,
        [hashtable]$AllParameters,
        [hashtable]$TemplateStructure
    )

    $content = @()
    $enabledDesc = @()

    foreach ($stage in $stageOrder) {
        $variant = $StageSelection[$stage]
        if ($variant -and $variant -ne "none") { $enabledDesc += $stage }
    }

    $content += "# Auto-generated profile for $AppType"
    $content += "# Stages: $($enabledDesc -join ', ')"
    $content += "# Generated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
    $content += ""
    $content += "parameters:"

    $usedParams = @{}
    foreach ($stage in $stageOrder) {
        $variant = $StageSelection[$stage]
        if (-not $variant -or $variant -eq "none") { continue }
        $templatePath = $TemplateStructure[$stage]["variants"][$variant]
        if ($templatePath) {
            $params = Get-TemplateParameters -FilePath $templatePath
            foreach ($p in $params) {
                if (-not $usedParams.ContainsKey($p.name)) { $usedParams[$p.name] = $p }
            }
        }
    }

    if ($usedParams.Count -eq 0) {
        $content += " # No parameters required"
    } else {
        foreach ($paramName in $usedParams.Keys) {
            $param = $usedParams[$paramName]
            $content += " - name: $($param.name)"
            $content += "   type: $($param.type)"
            $content += "   default: '$($param.default)'"
        }
    }

    $content += ""
    $content += "stages:"

    foreach ($stage in $stageOrder) {
        $variant = $StageSelection[$stage]
        if (-not $variant) { continue }

        $templatePath = $TemplateStructure[$stage]["variants"][$variant]
        if ($templatePath) {
            # ✅ Fixed relative path
            $relativePath = $templatePath -replace [regex]::Escape((Resolve-Path ".").Path), "" `
                -replace "^\\+", "" -replace "\\", "/"
            $relativePath = "../../../" + $relativePath.TrimStart("/")

            $content += " - template: $relativePath"

            $params = Get-TemplateParameters -FilePath $templatePath
            if ($params.Count -gt 0) {
                $content += "   parameters:"
                foreach ($p in $params) {
                    $content += "     $($p.name): ${{ parameters.$($p.name) }}"
                }
            } else {
                $content += "   parameters: {}"
            }
        }
    }

    return ($content -join "`n")
}

# ============================================================================
# MAIN EXECUTION
# ============================================================================
if (-not (Test-Path $ProfilesPath)) {
    New-Item -ItemType Directory -Path $ProfilesPath -Force | Out-Null
}

$totalGenerated = 0

foreach ($appType in $appTypes) {
    Write-Host "=========================================" -ForegroundColor Cyan
    Write-Host "Processing: $appType" -ForegroundColor Cyan
    Write-Host "=========================================" -ForegroundColor Cyan

    $templateStructure = Get-AppTemplateStructure -AppType $appType -TemplatesPath $TemplatesPath -AppSpecificStages $appSpecificStages -CommonStages $commonStages
    $appProfilePath = Join-Path $ProfilesPath $appType

    if (-not (Test-Path $appProfilePath)) {
        New-Item -ItemType Directory -Path $appProfilePath -Force | Out-Null
    }

    $stageSelection = @{}
    foreach ($stage in $stageOrder) {
        if ($templateStructure[$stage]["variants"].ContainsKey($appType)) {
            $stageSelection[$stage] = $appType
        } elseif ($templateStructure[$stage]["variants"].ContainsKey($stage)) {
            $stageSelection[$stage] = $stage
        } elseif ($templateStructure[$stage]["variants"].ContainsKey("none")) {
            $stageSelection[$stage] = "none"
        }
    }

    $profileContent = Generate-ProfileContent -AppType $appType -StageSelection $stageSelection -AllParameters @{} -TemplateStructure $templateStructure
    $filePath = Join-Path $appProfilePath "$appType-default.yaml"

    $utf8NoBom = New-Object System.Text.UTF8Encoding $false
    [System.IO.File]::WriteAllText($filePath, $profileContent, $utf8NoBom)
    Write-Host " Generated profile: $filePath" -ForegroundColor Green

    $totalGenerated++
}

# ============================================================================
# GENERATE README FILE
# ============================================================================
Write-Host ""
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "Generating README.md for profiles" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan

$readmePath = Join-Path $ProfilesPath "README.md"
$readmeContent = @()
$readmeContent += "# Auto-Generated DevOps Profiles"
$readmeContent += ""
$readmeContent += "This file is automatically generated by **generate-profiles.ps1**."
$readmeContent += "Please do not edit manually."
$readmeContent += ""
$readmeContent += "**Last updated:** $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
$readmeContent += ""
$readmeContent += "---"
$readmeContent += ""

foreach ($appType in $appTypes) {
    $appProfileDir = Join-Path $ProfilesPath $appType
    if (Test-Path $appProfileDir) {
        $files = Get-ChildItem -Path $appProfileDir -Filter "*.yaml" | Sort-Object Name
        $readmeContent += "## $appType Profiles"
        $readmeContent += ""
        if ($files.Count -eq 0) {
            $readmeContent += "_No profiles generated for $appType._"
        } else {
            foreach ($file in $files) {
                $readmeContent += "- `$($file.Name)`"
            }
        }
        $readmeContent += ""
    }
}

$utf8NoBom = New-Object System.Text.UTF8Encoding $false
[System.IO.File]::WriteAllText($readmePath, ($readmeContent -join "`n"), $utf8NoBom)

Write-Host "[SUCCESS] README.md updated at: $readmePath" -ForegroundColor Green
Write-Host ""
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "Generation Complete!" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "Total profiles generated: $totalGenerated" -ForegroundColor Green
Write-Host ""
