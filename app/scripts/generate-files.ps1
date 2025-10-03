# scripts/generate-profiles.ps1
# Generates Azure DevOps pipeline profiles by dynamically reading stage templates

param(
    [string]$TemplatesPath = "./app/templates",
    [string]$ProfilesPath = "./app/profiles",
    [switch]$Force
)

Write-Host ""
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "Azure DevOps Profile Generator" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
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
        Write-Host $trimmed
        
        # Detect start of parameters block
        if ($trimmed -match "^parameters:\s*$") {
            $insideParameters = $true
            continue
        }
        
        # Exit parameters block when we hit stages, jobs, or steps
        if ($insideParameters -and $trimmed -match "^(stages:|jobs:|steps:)") {
            break
        }
        
        # Capture parameter definitions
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
            # Extract stage name from filename
            # Expected format: <stagename>-<apptype>.yaml
            # Example: build-react.yaml, linting-react.yaml, unit-tests-react.yaml
            $fileName = $file.BaseName
            
            if ($fileName -match "^(.+)-$AppType$") {
                $stageName = $Matches[1]
                $stageTemplates[$stageName] = $file.FullName
            }
        }
    }
    
    # Also check for shared templates (not app-specific)
    $sharedTemplates = Get-ChildItem -Path $TemplatesPath -Filter "*-stage.yaml"
    foreach ($file in $sharedTemplates) {
        $stageName = $file.BaseName -replace "-stage$", ""
        if (-not $stageTemplates.ContainsKey($stageName)) {
            $stageTemplates[$stageName] = $file.FullName
        }
    }
    
    # Check for tool-specific templates (like sca-sonarqube.yaml, sca-trivy.yaml)
    $toolTemplates = Get-ChildItem -Path $TemplatesPath -Filter "*-*.yaml" | Where-Object { 
        $_.BaseName -notmatch "-$AppType$" -and $_.BaseName -notmatch "-stage$" -and $_.BaseName -notmatch "-none$"
    }
    
    foreach ($file in $toolTemplates) {
        $baseName = $file.BaseName
        
        # Pattern: <stage>-<tool>.yaml (e.g., sca-sonarqube.yaml)
        if ($baseName -match "^([^-]+)-(.+)$") {
            $stageName = $Matches[1]
            $toolName = $Matches[2]
            
            # Create a composite key for tool-specific stages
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
    
    # Header
    $enabledList = if ($EnabledStages.Count -gt 0) { $EnabledStages -join ", " } else { "none" }
    $content += "# Auto-generated profile for $AppType"
    $content += "# Enabled stages: $enabledList"
    $content += "# Generated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
    $content += ""
    
    # Parameters section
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
        $content += "  # No parameters required for this profile"
    }
    
    $content += ""
    
    # Stages section
    $content += "stages:"
    
    foreach ($stageKey in $EnabledStages) {
        if ($AllStageTemplates.ContainsKey($stageKey)) {
            $templatePath = $AllStageTemplates[$stageKey]
            
            # Make path relative to profiles directory
            $relativePath = $templatePath -replace [regex]::Escape((Resolve-Path ".").Path), ""
            $relativePath = $relativePath.TrimStart('\', '/')
            $relativePath = $relativePath -replace "\\", "/"
            $relativePath = "../" + $relativePath
            
            $content += "  - template: $relativePath"
            
            # Get parameters for this template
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
            # Use none template
            $stageName = $stageKey -replace "-.*$", ""  # Extract base stage name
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

# Discover app types by checking subdirectories in templates
$appTypes = Get-ChildItem -Path $TemplatesPath -Directory | Select-Object -ExpandProperty Name
Write-Host "[INFO] Discovered app types: $($appTypes -join ', ')" -ForegroundColor Cyan
Write-Host ""

$totalGenerated = 0
$profileReport = @()

# Process each app type
foreach ($appType in $appTypes) {
    Write-Host "Processing: $appType" -ForegroundColor Yellow
    Write-Host "-----------------------------------------" -ForegroundColor Yellow
    
    # Create app-specific profiles directory
    $appProfilePath = Join-Path $ProfilesPath $appType
    if (-not (Test-Path $appProfilePath)) {
        New-Item -ItemType Directory -Path $appProfilePath -Force | Out-Null
    }
    
    # Discover all stage templates for this app type
    $stageTemplates = Get-StageTemplates -AppType $appType -TemplatesPath $TemplatesPath
    
    Write-Host "  [INFO] Discovered $($stageTemplates.Count) stage templates:" -ForegroundColor Cyan
    foreach ($key in ($stageTemplates.Keys | Sort-Object)) {
        $templateName = Split-Path $stageTemplates[$key] -Leaf
        Write-Host "    - $key -> $templateName" -ForegroundColor Gray
    }
    
    # Collect all unique parameters from all templates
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
    
    # Get list of stage keys for combinations
    $stageKeys = $stageTemplates.Keys | Sort-Object
    
    if ($stageKeys.Count -eq 0) {
        Write-Host "  [WARN] No stage templates found for $appType" -ForegroundColor Yellow
        continue
    }
    
    # Generate all combinations (2^n where n is number of stages)
    $totalCombinations = [Math]::Pow(2, $stageKeys.Count)
    Write-Host "  [INFO] Generating $totalCombinations profile combinations..." -ForegroundColor Cyan
    
    for ($i = 0; $i -lt $totalCombinations; $i++) {
        # Convert to binary to determine which stages are enabled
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
        
        # Generate filename
        $fileName = ($fileNameParts -join "-") + ".yaml"
        $filePath = Join-Path $appProfilePath $fileName
        
        # Skip if exists and not forcing
        if ((Test-Path $filePath) -and -not $Force) {
            Write-Host "  [SKIP] $fileName" -ForegroundColor DarkGray
            continue
        }
        
        # Generate profile content
        $profileContent = Generate-ProfileContent `
            -AppType $appType `
            -EnabledStages $enabledStages `
            -AllStageTemplates $stageTemplates `
            -AllParameters $allParameters
        
        # Write to file with UTF8 encoding (no BOM)
        $utf8NoBom = New-Object System.Text.UTF8Encoding $false
        [System.IO.File]::WriteAllText($filePath, $profileContent, $utf8NoBom)
        
        Write-Host "  [OK] $fileName" -ForegroundColor Green
        $totalGenerated++
        
        # Add to report
        $reportItem = [PSCustomObject]@{
            AppType = $appType
            Profile = $fileName
        }
        
        # Add dynamic stage columns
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

# Generate README.md
$readmePath = Join-Path $ProfilesPath "README.md"
$readme = @()
$readme += "# Azure DevOps Deployment Profiles"
$readme += ""
$readme += "Auto-generated deployment profiles for different application types and stage combinations."
$readme += ""
$readme += "**Generated on:** $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
$readme += "**Total Profiles:** $totalGenerated"
$readme += ""
$readme += "## Available App Types"
$readme += ""

foreach ($appType in $appTypes) {
    $appProfiles = $profileReport | Where-Object { $_.AppType -eq $appType }
    $readme += "### $appType"
    $readme += ""
    $readme += "Total profiles: $($appProfiles.Count)"
    $readme += ""
}

$readme += "## Profile Matrix"
$readme += ""

# Group by app type for better readability
foreach ($appType in $appTypes) {
    $appProfiles = $profileReport | Where-Object { $_.AppType -eq $appType }
    
    if ($appProfiles.Count -eq 0) { continue }
    
    $readme += "### $appType Profiles"
    $readme += ""
    
    # Get all property names except AppType and Profile
    $stageColumns = $appProfiles[0].PSObject.Properties.Name | Where-Object { $_ -notin @('AppType', 'Profile') }
    
    # Create header
    $header = "| Profile |"
    $separator = "|---------|"
    foreach ($col in $stageColumns) {
        $header += " $col |"
        $separator += "------|"
    }
    
    $readme += $header
    $readme += $separator
    
    # Add rows
    foreach ($item in $appProfiles) {
        $row = "| ``$($item.Profile)`` |"
        foreach ($col in $stageColumns) {
            $row += " $($item.$col) |"
        }
        $readme += $row
    }
    
    $readme += ""
}

$readme += "## Usage Examples"
$readme += ""
$readme += "### Example 1: Using a Profile"
$readme += "```yaml"
$readme += "# azure-pipelines.yml"
$readme += "resources:"
$readme += "  repositories:"
$readme += "  - repository: templates"
$readme += "    type: git"
$readme += "    name: YourProject/pipeline-templates"
$readme += ""
$readme += "extends:"
$readme += "  template: profiles/react/react-build-linting-unit-tests-publish.yaml@templates"
$readme += "  parameters:"
$readme += "    applicationFolder: 'src/MyApp'"
$readme += "    nodeVersion: '20.x'"
$readme += "```"
$readme += ""
$readme += "### Example 2: Override Parameters"
$readme += "```yaml"
$readme += "extends:"
$readme += "  template: profiles/dotnet/dotnet-build-linting-unit-tests-sca-sonarqube-publish.yaml@templates"
$readme += "  parameters:"
$readme += "    applicationFolder: 'src/MyApp'"
$readme += "    dotnetVersion: '8.0.x'"
$readme += "    sonarQubeProjectKey: 'my-project-key'"
$readme += "    acrName: 'mycompanyacr'"
$readme += "```"
$readme += ""
$readme += "## Profile Naming Convention"
$readme += ""
$readme += "Profiles follow this pattern:"
$readme += '```'
$readme += 'appType-stage1-stage2-...-stageN.yaml'
$readme += '```'
$readme += ""
$readme += "Where each stage can be:"
$readme += "- The stage name (enabled)"
$readme += "- ``none`` (disabled)"
$readme += ""
$readme += "## Adding New Stages"
$readme += ""
$readme += "1. Create a new stage template in ``templates/<apptype>/`` or ``templates/``"
$readme += "2. Follow the naming convention: ``<stagename>-<apptype>.yaml`` or ``<stagename>-stage.yaml``"
$readme += "3. Run ``generate-profiles.ps1`` to regenerate all profiles"
$readme += ""
$readme += "## Adding New App Types"
$readme += ""
$readme += "1. Create a new directory under ``templates/``"
$readme += "2. Add stage templates following the naming convention"
$readme += "3. Run ``generate-profiles.ps1`` to generate profiles"

$utf8NoBom = New-Object System.Text.UTF8Encoding $false
[System.IO.File]::WriteAllText($readmePath, ($readme -join "`n"), $utf8NoBom)

Write-Host "[README] Generated at $readmePath" -ForegroundColor Cyan
Write-Host ""
Write-Host "Profile generation completed successfully!" -ForegroundColor Green
Write-Host ""