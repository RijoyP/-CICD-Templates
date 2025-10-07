# ==============================================================================
# FILE: scripts/generate-profiles.ps1
# ==============================================================================
# Generates Azure DevOps pipeline profiles by dynamically reading stage templates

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
Write-Host "Working Directory: $(Get-Location)"
Write-Host "Templates Path: $TemplatesPath"
Write-Host "Profiles Path: $ProfilesPath"
Write-Host ""

# Verify paths exist
if (-not (Test-Path $TemplatesPath)) {
    Write-Error "Templates path not found: $TemplatesPath"
    Write-Host "Current directory contents:"
    Get-ChildItem -Path "." | ForEach-Object { Write-Host "  $_" }
    exit 1
}

Write-Host "Templates directory found: $TemplatesPath"
Write-Host ""

# Function to extract parameters from a YAML template file
function Get-TemplateParameters {
    param(
        [string]$FilePath
    )
    
    $params = @()
    
    if (-not (Test-Path $FilePath)) {
        return $params
    }
    
    $lines = Get-Content $FilePath
    $insideParameters = $false
    
    foreach ($line in $lines) {
        $trimmed = $line.Trim()
        
        if ($trimmed -match "^parameters:\s*$") {
            $insideParameters = $true
            continue
        }
        
        if ($insideParameters -and $trimmed -match "^(stages:|jobs:|steps:)") {
            break
        }
        
        if ($insideParameters) {
            if ($trimmed -match "^-\s*name:\s*(\w+)") {
                $paramName = $Matches[1]
                $paramType = "string"
                $paramDefault = ""
                
                $paramBlock = @{
                    "name" = $paramName
                    "type" = $paramType
                    "default" = $paramDefault
                }
                
                $params += $paramBlock
            }
            elseif ($trimmed -match "^\s*type:\s*(\w+)" -and $params.Count -gt 0) {
                $params[-1]["type"] = $Matches[1]
            }
            elseif ($trimmed -match "^\s*default:\s*[""']?([^""']*)[""']?" -and $params.Count -gt 0) {
                $params[-1]["default"] = $Matches[1]
            }
        }
    }
    
    return $params
}

# Function to discover all stage templates for an app type
function Get-StageTemplates {
    param(
        [string]$AppType,
        [string]$TemplatesPath
    )
    
    $appTemplatePath = Join-Path $TemplatesPath $AppType
    $stageTemplates = @{}
    
    if (Test-Path $appTemplatePath) {
        $templateFiles = Get-ChildItem -Path $appTemplatePath -Filter "*.yaml"
        
        foreach ($file in $templateFiles) {
            $fileName = $file.BaseName
            
            if ($fileName -match "^(.+)-$AppType$") {
                $stageName = $Matches[1]
                $stageTemplates[$stageName] = $file.FullName
            }
        }
    }
    
    $sharedTemplates = Get-ChildItem -Path $TemplatesPath -Filter "*-stage.yaml"
    foreach ($file in $sharedTemplates) {
        $stageName = $file.BaseName -replace "-stage$", ""
        if (-not $stageTemplates.ContainsKey($stageName)) {
            $stageTemplates[$stageName] = $file.FullName
        }
    }
    
    $toolTemplates = Get-ChildItem -Path $TemplatesPath -Filter "*-*.yaml" | Where-Object { 
        $_.BaseName -notmatch "-$AppType$" -and $_.BaseName -notmatch "-stage$" -and $_.BaseName -notmatch "-none$"
    }
    
    foreach ($file in $toolTemplates) {
        $baseName = $file.BaseName
        
        if ($baseName -match "^([^-]+)-(.+)$") {
            $stageName = $Matches[1]
            $toolName = $Matches[2]
            
            $key = "$stageName-$toolName"
            $stageTemplates[$key] = $file.FullName
        }
    }
    
    return $stageTemplates
}

# Function to generate profile content
function Generate-ProfileContent {
    param(
        [string]$AppType,
        [array]$EnabledStages,
        [hashtable]$AllStageTemplates,
        [hashtable]$AllParameters
    )
    
    $content = @()
    
    $enabledList = if ($EnabledStages.Count -gt 0) { $EnabledStages -join ", " } else { "none" }
    $content += "# Auto-generated profile for $AppType"
    $content += "# Enabled stages: $enabledList"
    $content += "# Generated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
    $content += ""
    
    $content += "parameters:"
    
    if ($AllParameters.Count -gt 0) {
        foreach ($paramName in ($AllParameters.Keys | Sort-Object)) {
            $param = $AllParameters[$paramName]
            $content += "  - name: $paramName"
            $content += "    type: $($param.type)"
            
            if (![string]::IsNullOrEmpty($param.default)) {
                $content += "    default: '$($param.default)'"
            }
            else {
                $content += "    default: ''"
            }
        }
    }
    else {
        $content += "  # No parameters required"
    }
    
    $content += ""
    $content += "stages:"
    
    foreach ($stageKey in $EnabledStages) {
        if ($AllStageTemplates.ContainsKey($stageKey)) {
            $templatePath = $AllStageTemplates[$stageKey]
            
            $relativePath = $templatePath -replace [regex]::Escape((Resolve-Path ".").Path), ""
            $relativePath = $relativePath.TrimStart('\', '/')
            $relativePath = $relativePath -replace "\\", "/"
            $relativePath = "../" + $relativePath
            
            $content += "  - template: $relativePath"
            
            $templateParams = Get-TemplateParameters -FilePath $templatePath
            
            if ($templateParams.Count -gt 0) {
                $content += "    parameters:"
                foreach ($param in $templateParams) {
                    $paramName = $param.name
                    $content += "      $paramName`: `${{ parameters.$paramName }}"
                }
            }
            else {
                $content += "    parameters: {}"
            }
        }
        else {
            $stageName = $stageKey -replace "-.*$", ""
            $content += "  - template: ../templates/$stageName-none.yaml"
            $content += "    parameters: {}"
        }
    }
    
    return ($content -join "`n")
}

# Create profiles directory
if (-not (Test-Path $ProfilesPath)) {
    New-Item -ItemType Directory -Path $ProfilesPath -Force | Out-Null
    Write-Host "[CREATE] Profiles directory: $ProfilesPath" -ForegroundColor Green
}

# Discover app types
$appTypes = Get-ChildItem -Path $TemplatesPath -Directory | Select-Object -ExpandProperty Name

if ($appTypes.Count -eq 0) {
    Write-Host ""
    Write-Error "No app type directories found in $TemplatesPath"
    Write-Host ""
    Write-Host "Expected structure:"
    Write-Host "  templates/"
    Write-Host "    react/"
    Write-Host "      build-react.yaml"
    Write-Host "    dotnet/"
    Write-Host "      build-dotnet.yaml"
    Write-Host ""
    exit 1
}

Write-Host "[INFO] Discovered app types: $($appTypes -join ', ')" -ForegroundColor Cyan
Write-Host ""

$totalGenerated = 0
$profileReport = @()

foreach ($appType in $appTypes) {
    Write-Host "Processing: $appType" -ForegroundColor Yellow
    Write-Host "-----------------------------------------" -ForegroundColor Yellow
    
    $appProfilePath = Join-Path $ProfilesPath $appType
    if (-not (Test-Path $appProfilePath)) {
        New-Item -ItemType Directory -Path $appProfilePath -Force | Out-Null
    }
    
    $stageTemplates = Get-StageTemplates -AppType $appType -TemplatesPath $TemplatesPath
    
    Write-Host "  [INFO] Discovered $($stageTemplates.Count) stage templates:" -ForegroundColor Cyan
    foreach ($key in ($stageTemplates.Keys | Sort-Object)) {
        $templateName = Split-Path $stageTemplates[$key] -Leaf
        Write-Host "    - $key -> $templateName" -ForegroundColor Gray
    }
    
    $allParameters = @{}
    foreach ($templatePath in $stageTemplates.Values) {
        $params = Get-TemplateParameters -FilePath $templatePath
        foreach ($param in $params) {
            $paramName = $param.name
            if (-not $allParameters.ContainsKey($paramName)) {
                $allParameters[$paramName] = $param
            }
        }
    }
    
    Write-Host "  [INFO] Found $($allParameters.Count) unique parameters" -ForegroundColor Cyan
    
    $stageKeys = $stageTemplates.Keys | Sort-Object
    
    if ($stageKeys.Count -eq 0) {
        Write-Host "  [ERROR] No stage templates found for $appType" -ForegroundColor Red
        continue
    }
    
    $totalCombinations = [Math]::Pow(2, $stageKeys.Count)
    Write-Host "  [INFO] Generating $totalCombinations profile combinations..." -ForegroundColor Cyan
    
    for ($i = 0; $i -lt $totalCombinations; $i++) {
        $binary = [Convert]::ToString($i, 2).PadLeft($stageKeys.Count, '0')
        
        $enabledStages = @()
        $fileNameParts = @($appType)
        
        for ($j = 0; $j -lt $stageKeys.Count; $j++) {
            $stageKey = $stageKeys[$j]
            $isEnabled = $binary[$j] -eq '1'
            
            if ($isEnabled) {
                $enabledStages += $stageKey
                $fileNameParts += $stageKey
            }
            else {
                $fileNameParts += "none"
            }
        }
        
        $fileName = ($fileNameParts -join "-") + ".yaml"
        $filePath = Join-Path $appProfilePath $fileName
        
        if ((Test-Path $filePath) -and -not $Force) {
            Write-Host "  [SKIP] $fileName" -ForegroundColor DarkGray
            continue
        }
        
        $profileContent = Generate-ProfileContent `
            -AppType $appType `
            -EnabledStages $enabledStages `
            -AllStageTemplates $stageTemplates `
            -AllParameters $allParameters
        
        $utf8NoBom = New-Object System.Text.UTF8Encoding $false
        [System.IO.File]::WriteAllText($filePath, $profileContent, $utf8NoBom)
        
        Write-Host "  [OK] $fileName" -ForegroundColor Green
        $totalGenerated++
        
        $reportItem = [PSCustomObject]@{
            AppType = $appType
            Profile = $fileName
        }
        
        foreach ($stageKey in $stageKeys) {
            $reportItem | Add-Member -NotePropertyName $stageKey -NotePropertyValue $(if ($enabledStages -contains $stageKey) { "Yes" } else { "No" })
        }
        
        $profileReport += $reportItem
    }
    
    Write-Host ""
}

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "Generation Complete!" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "Total profiles generated: $totalGenerated" -ForegroundColor Green
Write-Host ""

# Generate README
$readmePath = Join-Path $ProfilesPath "README.md"
$readme = @()
$readme += "# Azure DevOps Deployment Profiles"
$readme += ""
$readme += "**Generated on:** $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
$readme += "**Total Profiles:** $totalGenerated"
$readme += ""

foreach ($appType in $appTypes) {
    $appProfiles = $profileReport | Where-Object { $_.AppType -eq $appType }
    
    if ($appProfiles.Count -eq 0) { continue }
    
    $readme += "### $appType Profiles"
    $readme += ""
    
    $stageColumns = $appProfiles[0].PSObject.Properties.Name | Where-Object { $_ -notin @('AppType', 'Profile') }
    
    $header = "| Profile |"
    $separator = "|---------|"
    foreach ($col in $stageColumns) {
        $header += " $col |"
        $separator += "------|"
    }
    
    $readme += $header
    $readme += $separator
    
    foreach ($item in $appProfiles) {
        $row = "| $($item.Profile) |"
        foreach ($col in $stageColumns) {
            $row += " $($item.$col) |"
        }
        $readme += $row
    }
    
    $readme += ""
}

$utf8NoBom = New-Object System.Text.UTF8Encoding $false
[System.IO.File]::WriteAllText($readmePath, ($readme -join "`n"), $utf8NoBom)

Write-Host "[README] Generated at $readmePath" -ForegroundColor Cyan
Write-Host ""
Write-Host "Profile generation completed successfully!" -ForegroundColor Green
Write-Host ""