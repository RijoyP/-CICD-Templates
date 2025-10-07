# ==============================================================================
# FILE: scripts/generate-profiles.ps1 (REDESIGNED)
# ==============================================================================
# Simplified profile generator with stage-level granularity

param(
    [string]$TemplatesPath = "./apps/templates",
    [string]$ProfilesPath = "./apps/profiles",
    [switch]$Force
)

Write-Host ""
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "Azure DevOps Profile Generator v2.0" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

# Verify templates path
if (-not (Test-Path $TemplatesPath)) {
    Write-Error "Templates path not found: $TemplatesPath"
    exit 1
}

# Define the main stages in order
$mainStages = @("build", "linting", "unit-tests", "sca", "publish")

# Define stage variants (jobs within stages)
$stageVariants = @{
    "sca" = @("none", "sonarqube", "trivy", "dependency", "all")
    "publish" = @("none", "publish")  # Can add variants like "acr", "docker-hub", "all" later
}

# Function to discover app-specific stage templates
function Get-AppStageTemplates {
    param(
        [string]$AppType,
        [string]$Stage
    )
    
    $appPath = Join-Path $TemplatesPath $AppType
    $stageFile = Join-Path $appPath "$Stage-$AppType.yaml"
    
    if (Test-Path $stageFile) {
        return $stageFile
    }
    
    return $null
}

# Function to discover stage variant templates
function Get-StageVariantTemplates {
    param(
        [string]$Stage
    )
    
    $variants = @{}
    
    # Look for stage-variant templates (e.g., sca-sonarqube.yaml, sca-trivy.yaml)
    $variantFiles = Get-ChildItem -Path $TemplatesPath -Filter "$Stage-*.yaml" | Where-Object {
        $_.BaseName -match "^$Stage-(.+)$" -and $_.BaseName -notmatch "-none$"
    }
    
    foreach ($file in $variantFiles) {
        if ($file.BaseName -match "^$Stage-(.+)$") {
            $variantName = $Matches[1]
            $variants[$variantName] = $file.FullName
        }
    }
    
    # Check for "all" variant (stage-stage.yaml) which includes all jobs
    $allVariantFile = Join-Path $TemplatesPath "$Stage-stage.yaml"
    if (Test-Path $allVariantFile) {
        $variants["all"] = $allVariantFile
    }
    
    return $variants
}

# Function to extract parameters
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

# Function to generate profile
function Generate-Profile {
    param(
        [string]$AppType,
        [hashtable]$StageConfig,
        [hashtable]$AllParameters
    )
    
    $content = @()
    
    # Build enabled stages description
    $enabledDesc = @()
    foreach ($stage in $mainStages) {
        $variant = $StageConfig[$stage]
        if ($variant -and $variant -ne "none") {
            if ($variant -eq $stage) {
                $enabledDesc += $stage
            } else {
                $enabledDesc += "$stage($variant)"
            }
        }
    }
    $description = if ($enabledDesc.Count -gt 0) { $enabledDesc -join ", " } else { "build only" }
    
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
            $content += "    default: '$($param.default)'"
        }
    }
    
    $content += ""
    $content += "stages:"
    
    # Add stages
    foreach ($stage in $mainStages) {
        $variant = $StageConfig[$stage]
        
        if ($variant -eq "none") {
            # Skip stage
            $content += "  - template: ../templates/$stage-none.yaml"
            $content += "    parameters: {}"
        }
        elseif ($variant -eq $stage) {
            # Use app-specific stage template
            $templatePath = Get-AppStageTemplates -AppType $AppType -Stage $stage
            if ($templatePath) {
                $relativePath = $templatePath -replace [regex]::Escape((Resolve-Path ".").Path), ""
                $relativePath = $relativePath.TrimStart('\', '/') -replace "\\", "/"
                $relativePath = "../" + $relativePath
                
                $content += "  - template: $relativePath"
                
                $params = Get-TemplateParameters -FilePath $templatePath
                if ($params.Count -gt 0) {
                    $content += "    parameters:"
                    foreach ($p in $params) {
                        $content += "      $($p.name): `${{ parameters.$($p.name) }}"
                    }
                } else {
                    $content += "    parameters: {}"
                }
            }
        }
        else {
            # Use variant template (e.g., sca-sonarqube.yaml)
            $variantPath = Join-Path $TemplatesPath "$stage-$variant.yaml"
            if (Test-Path $variantPath) {
                $relativePath = $variantPath -replace [regex]::Escape((Resolve-Path ".").Path), ""
                $relativePath = $relativePath.TrimStart('\', '/') -replace "\\", "/"
                $relativePath = "../" + $relativePath
                
                $content += "  - template: $relativePath"
                
                $params = Get-TemplateParameters -FilePath $variantPath
                if ($params.Count -gt 0) {
                    $content += "    parameters:"
                    foreach ($p in $params) {
                        $content += "      $($p.name): `${{ parameters.$($p.name) }}"
                    }
                } else {
                    $content += "    parameters: {}"
                }
            }
        }
    }
    
    return ($content -join "`n")
}

# Create profiles directory
if (-not (Test-Path $ProfilesPath)) {
    New-Item -ItemType Directory -Path $ProfilesPath -Force | Out-Null
}

# Discover app types
$appTypes = Get-ChildItem -Path $TemplatesPath -Directory | Select-Object -ExpandProperty Name

if ($appTypes.Count -eq 0) {
    Write-Error "No app type directories found"
    exit 1
}

Write-Host "[INFO] Discovered app types: $($appTypes -join ', ')" -ForegroundColor Cyan
Write-Host ""

$totalGenerated = 0

foreach ($appType in $appTypes) {
    Write-Host "Processing: $appType" -ForegroundColor Yellow
    Write-Host "-----------------------------------------" -ForegroundColor Yellow
    
    $appProfilePath = Join-Path $ProfilesPath $appType
    if (-not (Test-Path $appProfilePath)) {
        New-Item -ItemType Directory -Path $appProfilePath -Force | Out-Null
    }
    
    # Collect all parameters
    $allParameters = @{}
    foreach ($stage in $mainStages) {
        # Get app-specific template params
        $templatePath = Get-AppStageTemplates -AppType $appType -Stage $stage
        if ($templatePath) {
            $params = Get-TemplateParameters -FilePath $templatePath
            foreach ($p in $params) {
                if (-not $allParameters.ContainsKey($p.name)) {
                    $allParameters[$p.name] = $p
                }
            }
        }
        
        # Get variant template params
        if ($stageVariants.ContainsKey($stage)) {
            $variants = Get-StageVariantTemplates -Stage $stage
            foreach ($variantPath in $variants.Values) {
                $params = Get-TemplateParameters -FilePath $variantPath
                foreach ($p in $params) {
                    if (-not $allParameters.ContainsKey($p.name)) {
                        $allParameters[$p.name] = $p
                    }
                }
            }
        }
    }
    
    Write-Host "  [INFO] Found $($allParameters.Count) unique parameters" -ForegroundColor Cyan
    
    # Generate profiles for all combinations
    # Build: always included (none or stage name)
    # Other stages: none or stage name
    # Multi-job stages (SCA): none, individual variants, or "all"
    
    $buildOptions = @("build", "none")
    $lintingOptions = @("none", "linting")
    $unitTestsOptions = @("none", "unit-tests")
    $scaOptions = $stageVariants["sca"]
    $publishOptions = $stageVariants["publish"]
    
    $profileCount = 0
    
    foreach ($build in $buildOptions) {
        foreach ($linting in $lintingOptions) {
            foreach ($unitTests in $unitTestsOptions) {
                foreach ($sca in $scaOptions) {
                    foreach ($publish in $publishOptions) {
                        
                        # Build file name
                        $nameParts = @($appType)
                        
                        $nameParts += if ($build -eq "build") { "build" } else { "none" }
                        $nameParts += $linting
                        $nameParts += $unitTests
                        $nameParts += $sca
                        $nameParts += $publish
                        
                        $fileName = ($nameParts -join "-") + ".yaml"
                        $filePath = Join-Path $appProfilePath $fileName
                        
                        if ((Test-Path $filePath) -and -not $Force) {
                            continue
                        }
                        
                        # Build stage config
                        $stageConfig = @{
                            "build" = $build
                            "linting" = $linting
                            "unit-tests" = $unitTests
                            "sca" = $sca
                            "publish" = $publish
                        }
                        
                        $profileContent = Generate-Profile -AppType $appType -StageConfig $stageConfig -AllParameters $allParameters
                        
                        $utf8NoBom = New-Object System.Text.UTF8Encoding $false
                        [System.IO.File]::WriteAllText($filePath, $profileContent, $utf8NoBom)
                        
                        Write-Host "  [OK] $fileName" -ForegroundColor Green
                        $profileCount++
                        $totalGenerated++
                    }
                }
            }
        }
    }
    
    Write-Host "  [INFO] Generated $profileCount profiles for $appType" -ForegroundColor Cyan
    Write-Host ""
}

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "Generation Complete!" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "Total profiles generated: $totalGenerated" -ForegroundColor Green
Write-Host ""

# Generate README
$readmePath = Join-Path $ProfilesPath "README.md"
$readme = @"
# Azure DevOps Pipeline Profiles

**Generated:** $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')
**Total Profiles:** $totalGenerated

## Profile Naming Convention

``apptype-build-linting-unit-tests-sca-publish.yaml``

### Stage Options

- **build**: ``build`` or ``none``
- **linting**: ``none`` or ``linting``
- **unit-tests**: ``none`` or ``unit-tests``  
- **sca**: ``none``, ``sonarqube``, ``trivy``, ``dependency``, or ``all``
- **publish**: ``none`` or ``publish``

## Examples

| Profile | Description |
|---------|-------------|
| ``dotnet-build-none-none-none-none.yaml`` | Build only |
| ``dotnet-build-linting-unit-tests-none-none.yaml`` | Build + Linting + Tests |
| ``dotnet-build-linting-unit-tests-sonarqube-publish.yaml`` | Full pipeline with SonarQube |
| ``dotnet-build-linting-unit-tests-trivy-publish.yaml`` | Full pipeline with Trivy |
| ``dotnet-build-linting-unit-tests-all-publish.yaml`` | Full pipeline with ALL SCA tools |

## Usage

````yaml
resources:
  repositories:
  - repository: templates
    type: git
    name: YourProject/pipeline-templates

extends:
  template: profiles/dotnet/dotnet-build-linting-unit-tests-all-publish.yaml@templates
  parameters:
    applicationFolder: 'src/MyApp'
    dotnetVersion: '8.0.x'
````
"@

$utf8NoBom = New-Object System.Text.UTF8Encoding $false
[System.IO.File]::WriteAllText($readmePath, $readme, $utf8NoBom)

Write-Host "[README] Generated at $readmePath" -ForegroundColor Cyan
Write-Host ""