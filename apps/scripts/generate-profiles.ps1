# ==============================================================================
# FILE: scripts/generate-profiles.ps1
# Fully dynamic Azure DevOps profile generator with auto-discovery
# ==============================================================================

param(
    [string]$TemplatesPath = "./apps/templates",
    [string]$ProfilesPath  = "./apps/profiles",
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
# HARD-CODED CONFIGURATION
# ============================================================================
$stageOrder = @("build", "linting", "unit-tests", "sca", "publish")
$specialFolders = @("shared", "none", "sca", "publish")

Write-Host "[CONFIG] Stage Order: $($stageOrder -join ' -> ')" -ForegroundColor Cyan
Write-Host ""

# ============================================================================
# DISCOVER APP TYPES
# ============================================================================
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
        if ($insideParameters -and $trimmed -match "^- name:\s*(\w+)") {
            $params += @{
                "name"    = $Matches[1]
                "type"    = "string"
                "default" = ""
            }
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

function Get-RelativePath {
    param([string]$FromPath, [string]$ToPath)
    $fromUri = (New-Object System.Uri ((Resolve-Path $FromPath).Path))
    $toUri = (New-Object System.Uri ((Resolve-Path $ToPath).Path))
    if ($fromUri.Scheme -ne $toUri.Scheme) { return $ToPath }
    $relativeUri = $fromUri.MakeRelativeUri($toUri)
    return [System.Uri]::UnescapeDataString($relativeUri.ToString()) -replace '\\','/'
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
        if ($variant -and $variant -ne "none") {
            if ($variant -eq $AppType -or $variant -eq $stage) { $enabledDesc += $stage }
            elseif ($variant -eq "all") { $enabledDesc += "$stage(all)" }
            else { $enabledDesc += "$stage($variant)" }
        }
    }

    $description = if ($enabledDesc.Count -gt 0) { $enabledDesc -join ", " } else { "none" }

    $content += "# Auto-generated profile for $AppType"
    $content += "# Stages: $description"
    $content += "# Generated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
    $content += ""

    $usedParameters = @{}
    foreach ($stage in $stageOrder) {
        $variant = $StageSelection[$stage]
        if (-not $variant -or $variant -eq "none") { continue }
        $templatePath = $TemplateStructure[$stage]["variants"][$variant]
        if ($templatePath) {
            $templateParams = Get-TemplateParameters -FilePath $templatePath
            foreach ($param in $templateParams) {
                $paramName = $param.name
                $key = "$stage-$variant-$paramName"
                if (-not $usedParameters.ContainsKey($paramName)) {
                    $usedParameters[$paramName] = $param
                }
            }
        }
    }

    $content += "parameters:"
    if ($usedParameters.Count -gt 0) {
        foreach ($paramName in ($usedParameters.Keys | Sort-Object)) {
            $param = $usedParameters[$paramName]
            $defaultValue = if (![string]::IsNullOrEmpty($param.default)) { $param.default } else { "" }
            $content += "  - name: $paramName"
            $content += "    type: $($param.type)"
            $content += "    default: '$defaultValue'"
        }
    } else { $content += "  # No parameters required for this profile" }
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
        } else {
            $templatePath = $TemplateStructure[$stage]["variants"][$variant]
            if ($templatePath) {
                $templateRelativePath = Get-RelativePath -FromPath $profileDir -ToPath $templatePath
                $content += "  - template: ../../$templateRelativePath"
                $templateParams = Get-TemplateParameters -FilePath $templatePath
                if ($templateParams.Count -gt 0) {
                    $content += "    parameters:"
                    foreach ($p in $templateParams) { $content += "      $($p.name): `${{ parameters.$($p.name) }}" }
                } else { $content += "    parameters: {}" }
            }
        }
    }

    return ($content -join "`n")
}

function Generate-ProfileReadme {
    param([string]$ProfilesRoot, [string]$TemplatesRoot)
    $readmePath = Join-Path $ProfilesRoot "README.md"
    $markdown = @()
    $markdown += "# 🧭 Azure DevOps Pipeline Profiles"
    $markdown += ""
    $markdown += "This file is **auto-generated** by `generate-profiles.ps1`. Do not edit manually."
    $markdown += ""
    $markdown += "Each profile combines **build**, **linting**, **unit-test**, **SCA**, and **publish** stages using templates from `apps/templates/`."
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
            $referencedTemplates=@()

            foreach ($line in $content -split "`n") {
                if ($line -match "template:\s*\.\./\.\./templates/(.+?\.yaml)") {
                    $templateRel = $matches[1]
                    $referencedTemplates += (Join-Path $TemplatesRoot $templateRel)
                    if ($templateRel -match "build-") { $build=$templateRel }
                    elseif ($templateRel -match "linting-") { $lint=$templateRel }
                    elseif ($templateRel -match "unit-tests-") { $unit=$templateRel }
                    elseif ($templateRel -match "sca-") { $sca=$templateRel }
                    elseif ($templateRel -match "publish-") { $publish=$templateRel }
                    elseif ($templateRel -match "none/") {
                        if ($templateRel -match "build-") { $build="none" }
                        elseif ($templateRel -match "linting-") { $lint="none" }
                        elseif ($templateRel -match "unit-tests-") { $unit="none" }
                        elseif ($templateRel -match "sca-") { $sca="none" }
                        elseif ($templateRel -match "publish-") { $publish="none" }
                    }
                }
            }

            foreach ($tmpl in $referencedTemplates) {
                $tmplParams = Get-TemplateParameters -FilePath $tmpl
                if ($tmplParams.Count -gt 0) { $params += $tmplParams | ForEach-Object { $_.name } }
            }

            $params = $params | Sort-Object -Unique
            $paramsStr = if ($params.Count -gt 0) { $params -join ", " } else { "-" }

            $markdown += ("| {0}/{1} | {2} | {3} | {4} | {5} | {6} | {7} |" -f `
                $appType, $profileName, $build, $lint, $unit, $sca, $publish, $paramsStr)
        }
    }

    $markdown += ("`n> Last updated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')`n")
    Set-Content -Path $readmePath -Value ($markdown -join "`n") -Encoding UTF8
    Write-Host "✅ README.md successfully generated at $readmePath" -ForegroundColor Green
}

# ============================================================================
# MAIN EXECUTION
# ============================================================================

if (-not (Test-Path $ProfilesPath)) { New-Item -ItemType Directory -Path $ProfilesPath -Force | Out-Null }

$totalGenerated = 0
foreach ($appType in $appTypes) {
    Write-Host "=========================================" -ForegroundColor Cyan
    Write-Host "Processing: $appType" -ForegroundColor Cyan
    Write-Host "=========================================" -ForegroundColor Cyan

    # Discover template structure
    $templateStructure = @{}
    $appPath = Join-Path $TemplatesPath $appType
    $nonePath = Join-Path $TemplatesPath "none"

    foreach ($stage in $stageOrder) {
        $templateStructure[$stage] = @{ "variants" = @{}; "isCommon" = $false }

        if ($stage -in $app
