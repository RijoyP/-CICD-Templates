# ==============================================================================
# FILE: scripts/generate-profiles.ps1 (FULLY DYNAMIC - FIXED)
# ==============================================================================
# Generates profiles by dynamically discovering all templates and jobs
# Only hardcoded: Stage order (build, linting, unit-tests, sca, publish)

param(
    [string]$TemplatesPath = "./apps/templates",
    [string]$ProfilesPath = "./apps/profiles",
    [switch]$Force
)

Write-Host ""
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "Azure DevOps Profile Generator (Dynamic)" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

if (-not (Test-Path $TemplatesPath)) {
    Write-Error "Templates path not found: $TemplatesPath"
    exit 1
}

# ONLY HARDCODED THING: Stage execution order
$stageOrder = @("build", "linting", "unit-tests", "sca", "publish")

Write-Host "[CONFIG] Stage Order: $($stageOrder -join ' -> ')" -ForegroundColor Cyan
Write-Host ""

# Function to extract parameters from YAML
function Get-TemplateParameters {
    param([string]$FilePath)
    
    if (-not (Test-Path $FilePath)) { return @() }
    
    $params = @()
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
        
        if ($insideParameters -and $trimmed -match "^-\s*name:\s*(\w+)") {
            $paramName = $Matches[1]
            $params += @{
                "name" = $paramName
                "type" = "string"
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

# Function to discover all templates for an app type
function Get-AppTemplateStructure {
    param(
        [string]$AppType,
        [string]$TemplatesPath
    )
    
    $structure = @{}
    
    Write-Host "  Discovering templates for: $AppType" -ForegroundColor Yellow
    
    foreach ($stageName in $stageOrder) {
        $structure[$stageName] = @{
            "variants" = @{}
            "hasAppSpecific" = $false
        }
        
        # 1. Check for app-specific template (this becomes the main stage variant)
        $appTemplatePath = Join-Path $TemplatesPath $AppType
        $appStageFile = Join-Path $appTemplatePath "$stageName-$AppType.yaml"
        
        if (Test-Path $appStageFile) {
            $structure[$stageName]["variants"][$stageName] = $appStageFile
            $structure[$stageName]["hasAppSpecific"] = $true
            Write-Host "    [APP] $stageName -> $stageName-$AppType.yaml" -ForegroundColor Green
        }
        
        # 2. Discover all job-level variants for this stage
        # Pattern: stage-jobname.yaml (e.g., sca-sonarqube.yaml, sca-trivy.yaml)
        $stageVariants = Get-ChildItem -Path $TemplatesPath -Filter "$stageName-*.yaml" | Where-Object {
            $_.BaseName -notmatch "-$AppType$" -and $_.BaseName -notmatch "-none$"
        }
        
        foreach ($variantFile in $stageVariants) {
            if ($variantFile.BaseName -match "^$stageName-(.+)$") {
                $variantName = $Matches[1]
                $structure[$stageName]["variants"][$variantName] = $variantFile.FullName
                Write-Host "    [VAR] $stageName -> $variantName ($($variantFile.Name))" -ForegroundColor Cyan
            }
        }
        
        # 3. Always ensure 'none' option exists
        $noneFile = Join-Path $TemplatesPath "$stageName-none.yaml"
        if (Test-Path $noneFile) {
            $structure[$stageName]["variants"]["none"] = $noneFile
        }
        else {
            Write-Host "    [WARN] Missing $stageName-none.yaml" -ForegroundColor Yellow
        }
    }
    
    return $structure
}

# Function to generate profile content
function Generate-ProfileContent {
    param(
        [string]$AppType,
        [hashtable]$StageSelection,
        [hashtable]$AllParameters,
        [hashtable]$TemplateStructure
    )
    
    $content = @()
    
    # Build description
    $enabledDesc = @()
    foreach ($stage in $stageOrder) {
        $variant = $StageSelection[$stage]
        if ($variant -and $variant -ne "none") {
            # For "all" variant or stage name variant
            if ($variant -eq "all") {
                $enabledDesc += "$stage(all jobs)"
            }
            elseif ($variant -eq $stage) {
                $enabledDesc += $stage
            }
            else {
                $enabledDesc += "$stage($variant)"
            }
        }
    }
    $description = if ($enabledDesc.Count -gt 0) { $enabledDesc -join ", " } else { "none" }
    
    $content += "# Auto-generated profile for $AppType"
    $content += "# Stages: $description"
    $content += "# Generated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
    $content += ""
    
    # Parameters
    $content += "parameters:"
    if ($AllParameters.Count -gt 0) {
        foreach ($paramName in ($AllParameters.Keys | Sort-Object)) {
            $param = $AllParameters[$paramName]
            $content += "  - name: $paramName"
            $content += "    type: $($param.type)"
            $defaultValue = if (![string]::IsNullOrEmpty($param.default)) { $param.default } else { "" }
            $content += "    default: '$defaultValue'"
        }
    }
    
    $content += ""
    $content += "stages:"
    
    # Add stages
    foreach ($stage in $stageOrder) {
        $variant = $StageSelection[$stage]
        
        if (-not $variant -or $variant -eq "none") {
            # Use none template
            $noneTemplate = $TemplateStructure[$stage]["variants"]["none"]
            if ($noneTemplate) {
                $relativePath = $noneTemplate -replace [regex]::Escape((Resolve-Path ".").Path), ""
                $relativePath = $relativePath.TrimStart('\', '/') -replace "\\", "/"
                $relativePath = "../" + $relativePath
                
                $content += "  - template: $relativePath"
                $content += "    parameters: {}"
            }
        }
        else {
            # Use specified variant
            $templatePath = $TemplateStructure[$stage]["variants"][$variant]
            
            if ($templatePath) {
                $relativePath = $templatePath -replace [regex]::Escape((Resolve-Path ".").Path), ""
                $relativePath = $relativePath.TrimStart('\', '/') -replace "\\", "/"
                $relativePath = "../" + $relativePath
                
                $content += "  - template: $relativePath"
                
                # Get parameters for this template
                $templateParams = Get-TemplateParameters -FilePath $templatePath
                
                if ($templateParams.Count -gt 0) {
                    $content += "    parameters:"
                    foreach ($p in $templateParams) {
                        $content += "      $($p.name): `${{ parameters.$($p.name) }}"
                    }
                }
                else {
                    $content += "    parameters: {}"
                }
            }
        }
    }
    
    return ($content -join "`n")
}

# Main execution
if (-not (Test-Path $ProfilesPath)) {
    New-Item -ItemType Directory -Path $ProfilesPath -Force | Out-Null
}

# Discover app types
$appTypes = Get-ChildItem -Path $TemplatesPath -Directory | Select-Object -ExpandProperty Name

if ($appTypes.Count -eq 0) {
    Write-Error "No app type directories found in $TemplatesPath"
    exit 1
}

Write-Host "[INFO] Discovered app types: $($appTypes -join ', ')" -ForegroundColor Green
Write-Host ""

$totalGenerated = 0

foreach ($appType in $appTypes) {
    Write-Host "=========================================" -ForegroundColor Cyan
    Write-Host "Processing: $appType" -ForegroundColor Cyan
    Write-Host "=========================================" -ForegroundColor Cyan
    
    # Discover template structure
    $templateStructure = Get-AppTemplateStructure -AppType $appType -TemplatesPath $TemplatesPath
    
    # Collect all parameters from all templates
    Write-Host ""
    Write-Host "  Collecting parameters..." -ForegroundColor Yellow
    $allParameters = @{}
    
    foreach ($stage in $stageOrder) {
        foreach ($variant in $templateStructure[$stage]["variants"].Keys) {
            if ($variant -eq "none") { continue }
            
            $templatePath = $templateStructure[$stage]["variants"][$variant]
            $params = Get-TemplateParameters -FilePath $templatePath
            
            foreach ($p in $params) {
                if (-not $allParameters.ContainsKey($p.name)) {
                    $allParameters[$p.name] = $p
                }
            }
        }
    }
    
    Write-Host "  Found $($allParameters.Count) unique parameters" -ForegroundColor Green
    
    # Build variant options for each stage
    Write-Host ""
    Write-Host "  Building stage variant options..." -ForegroundColor Yellow
    
    $stageOptions = @{}
    foreach ($stage in $stageOrder) {
        $options = @("none")
        
        # Add all discovered variants except 'none'
        foreach ($variant in $templateStructure[$stage]["variants"].Keys) {
            if ($variant -ne "none") {
                $options += $variant
            }
        }
        
        $stageOptions[$stage] = $options
        Write-Host "    $stage`: $($options -join ', ')" -ForegroundColor Cyan
    }
    
    # Generate all combinations
    Write-Host ""
    Write-Host "  Generating profiles..." -ForegroundColor Yellow
    
    $appProfilePath = Join-Path $ProfilesPath $appType
    if (-not (Test-Path $appProfilePath)) {
        New-Item -ItemType Directory -Path $appProfilePath -Force | Out-Null
    }
    
    $profileCount = 0
    
    # Generate combinations recursively
    function Generate-Combinations {
        param(
            [int]$StageIndex,
            [hashtable]$CurrentSelection
        )
        
        if ($StageIndex -ge $stageOrder.Count) {
            # Generate profile for this combination
            $script:profileCount++
            
            # Build filename - use stage name or variant name, "none" if not used
            $nameParts = @($appType)
            foreach ($stage in $stageOrder) {
                $variant = $CurrentSelection[$stage]
                $nameParts += $variant
            }
            
            $fileName = ($nameParts -join "-") + ".yaml"
            $filePath = Join-Path $appProfilePath $fileName
            
            if ((Test-Path $filePath) -and -not $Force) {
                return
            }
            
            $profileContent = Generate-ProfileContent `
                -AppType $appType `
                -StageSelection $CurrentSelection `
                -AllParameters $allParameters `
                -TemplateStructure $templateStructure
            
            $utf8NoBom = New-Object System.Text.UTF8Encoding $false
            [System.IO.File]::WriteAllText($filePath, $profileContent, $utf8NoBom)
            
            if ($profileCount % 50 -eq 0) {
                Write-Host "    Generated $profileCount profiles..." -ForegroundColor Gray
            }
            
            return
        }
        
        $currentStage = $stageOrder[$StageIndex]
        $options = $stageOptions[$currentStage]
        
        foreach ($option in $options) {
            $newSelection = $CurrentSelection.Clone()
            $newSelection[$currentStage] = $option
            Generate-Combinations -StageIndex ($StageIndex + 1) -CurrentSelection $newSelection
        }
    }
    
    # Start generation
    Generate-Combinations -StageIndex 0 -CurrentSelection @{}
    
    Write-Host ""
    Write-Host "  [COMPLETE] Generated $profileCount profiles for $appType" -ForegroundColor Green
    $totalGenerated += $profileCount
    Write-Host ""
}

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "Generation Complete!" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "Total profiles generated: $totalGenerated" -ForegroundColor Green
Write-Host ""

# Generate summary
$readmePath = Join-Path $ProfilesPath "README.md"
$readme = @"
# Azure DevOps Pipeline Profiles

**Generated:** $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')
**Total Profiles:** $totalGenerated

## Profile Naming Convention

``apptype-build-linting-unit-tests-sca-publish.yaml``

- Use stage name (e.g., ``build``, ``linting``) when stage is enabled with app-specific template
- Use ``none`` when stage is disabled
- Use variant name (e.g., ``sonarqube``, ``trivy``, ``all``) for multi-job stages

## Examples

| Profile | Description |
|---------|-------------|
| ``dotnet-build-none-none-none-none.yaml`` | Build only |
| ``dotnet-build-linting-none-none-none.yaml`` | Build + Linting |
| ``dotnet-build-linting-unit-tests-none-none.yaml`` | Build + Linting + Tests |
| ``dotnet-build-linting-unit-tests-sonarqube-none.yaml`` | + SonarQube only |
| ``dotnet-build-linting-unit-tests-trivy-none.yaml`` | + Trivy only |
| ``dotnet-build-linting-unit-tests-all-none.yaml`` | + ALL SCA tools |
| ``dotnet-build-linting-unit-tests-all-publish.yaml`` | Full pipeline |

## SCA Variants Explained

"@

foreach ($appType in $appTypes) {
    $templateStructure = Get-AppTemplateStructure -AppType $appType -TemplatesPath $TemplatesPath
    
    $readme += "`n### $appType SCA Options`n`n"
    
    $scaVariants = $templateStructure["sca"]["variants"].Keys | Where-Object { $_ -ne "none" } | Sort-Object
    foreach ($variant in $scaVariants) {
        $templateFile = Split-Path $templateStructure["sca"]["variants"][$variant] -Leaf
        if ($variant -eq "all") {
            $readme += "- **$variant**: Runs ALL SCA jobs in parallel (template: ``$templateFile``)`n"
        }
        elseif ($variant -eq "sca") {
            $readme += "- **$variant**: Runs the main SCA stage`n"
        }
        else {
            $readme += "- **$variant**: Runs only $variant job (template: ``$templateFile``)`n"
        }
    }
}

$readme += @"

## Usage Examples

### Use Single SCA Tool
````yaml
extends:
  template: profiles/dotnet/dotnet-build-linting-unit-tests-sonarqube-none.yaml@templates
  parameters:
    sonarQubeProjectKey: 'my-project'
````

### Use All SCA Tools (Parallel Execution)
````yaml
extends:
  template: profiles/dotnet/dotnet-build-linting-unit-tests-all-publish.yaml@templates
  parameters:
    sonarQubeProjectKey: 'my-project'
    trivySeverity: 'HIGH,CRITICAL'
    dependencyCheckVersion: '8.4.0'
````

## Adding New Jobs

1. Create new template: ``templates/sca-newjob.yaml``
2. Run: ``.\scripts\generate-profiles.ps1 -Force``
3. New profiles automatically include new job as an option!

**No code changes needed!**
"@

$utf8NoBom = New-Object System.Text.UTF8Encoding $false
[System.IO.File]::WriteAllText($readmePath, $readme, $utf8NoBom)

Write-Host "[README] Generated at $readmePath" -ForegroundColor Cyan
Write-Host ""
Write-Host "[SUCCESS] All profiles generated!" -ForegroundColor Green
Write-Host ""
Write-Host "Profile naming:" -ForegroundColor Yellow
Write-Host "  - Stage name (e.g., 'build', 'linting') = stage enabled" -ForegroundColor White
Write-Host "  - 'none' = stage disabled" -ForegroundColor White
Write-Host "  - Variant name (e.g., 'sonarqube', 'all') = specific job or all jobs" -ForegroundColor White
Write-Host ""