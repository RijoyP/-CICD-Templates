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
    
    # Collect only parameters used by enabled stages
    $usedParameters = @{}
    
    foreach ($stage in $stageOrder) {
        $variant = $StageSelection[$stage]
        
        # Skip disabled stages
        if (-not $variant -or $variant -eq "none") {
            continue
        }
        
        # Get template path for this stage
        $templatePath = $TemplateStructure[$stage]["variants"][$variant]
        
        if ($templatePath) {
            # Get parameters for this specific template
            $templateParams = Get-TemplateParameters -FilePath $templatePath
            
            foreach ($param in $templateParams) {
                $paramName = $param.name
                # Look for this parameter in AllParameters by matching stage and variant
                foreach ($key in $AllParameters.Keys) {
                    $p = $AllParameters[$key]
                    if ($p.name -eq $paramName -and $p.stage -eq $stage -and $p.variant -eq $variant) {
                        if (-not $usedParameters.ContainsKey($paramName)) {
                            $usedParameters[$paramName] = $p
                        }
                        break
                    }
                }
            }
        }
    }
    
    # Parameters section - only include used parameters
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
        $content += "  # No parameters required for this profile"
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
                $paramKey = "$stage-$variant-$($p.name)"  # Create unique key with stage context
                if (-not $allParameters.ContainsKey($paramKey)) {
                    $allParameters[$paramKey] = @{
                        "name" = $p.name
                        "type" = $p.type
                        "default" = $p.default
                        "stage" = $stage
                        "variant" = $variant
                    }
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

# Generate Enhanced README with colors and categorization
Write-Host "  Generating enhanced README..." -ForegroundColor Yellow

$readmePath = Join-Path $ProfilesPath "README.md"

# Categorize profiles by stage count
$profilesByCategory = @{
    "Basic" = @()
    "Standard" = @()
    "Advanced" = @()
    "Complete" = @()
}

foreach ($appType in $appTypes) {
    $appProfilePath = Join-Path $ProfilesPath $appType
    if (-not (Test-Path $appProfilePath)) { continue }
    
    $appProfiles = Get-ChildItem -Path $appProfilePath -Filter "*.yaml" | Sort-Object Name
    
    foreach ($profile in $appProfiles) {
        $parts = $profile.BaseName -split "-"
        $stageParts = $parts[1..($parts.Length-1)]
        $enabledCount = ($stageParts | Where-Object { $_ -ne "none" }).Count
        
        $profileInfo = @{
            "AppType" = $appType
            "FileName" = $profile.Name
            "Stages" = $stageParts
            "EnabledCount" = $enabledCount
        }
        
        if ($enabledCount -le 2) {
            $profilesByCategory["Basic"] += $profileInfo
        } elseif ($enabledCount -eq 3) {
            $profilesByCategory["Standard"] += $profileInfo
        } elseif ($enabledCount -eq 4) {
            $profilesByCategory["Advanced"] += $profileInfo
        } else {
            $profilesByCategory["Complete"] += $profileInfo
        }
    }
}

$readme = @"
# Azure DevOps Pipeline Profiles

> Auto-generated pipeline profiles with intelligent categorization and visual indicators

**Generated:** ``$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')``  
**Total Profiles:** **$totalGenerated**  
**App Types:** ``$($appTypes -join ', ')``

---

## Quick Stats

| Metric | Value |
|--------|-------|
| [BASIC] Basic Profiles | **$($profilesByCategory["Basic"].Count)** |
| [STANDARD] Standard Profiles | **$($profilesByCategory["Standard"].Count)** |
| [ADVANCED] Advanced Profiles | **$($profilesByCategory["Advanced"].Count)** |
| [COMPLETE] Complete Profiles | **$($profilesByCategory["Complete"].Count)** |
| **Total** | **$totalGenerated** |

---

## Profile Categories

### Legend
- **[ ]** = Stage disabled
- **[X]** = Stage enabled (main template)
- **[V]** = Job variant (e.g., sonarqube, trivy)
- **[A]** = All jobs (parallel execution)

---

"@

# Add each category
$categories = @(
    @{ Key = "Basic"; Icon = "[BASIC]"; Description = "Build only or minimal stages (1-2 enabled)"; Color = "blue" }
    @{ Key = "Standard"; Icon = "[STANDARD]"; Description = "Build + Linting + Tests (3 enabled)"; Color = "green" }
    @{ Key = "Advanced"; Icon = "[ADVANCED]"; Description = "Includes SCA analysis (4 enabled)"; Color = "yellow" }
    @{ Key = "Complete"; Icon = "[COMPLETE]"; Description = "Full pipeline with all stages (5 enabled)"; Color = "red" }
)

foreach ($category in $categories) {
    $profiles = $profilesByCategory[$category.Key]
    
    $readme += "## $($category.Icon) $($category.Key) Profiles`n`n"
    $readme += "> $($category.Description)`n`n"
    $readme += "**Count:** $($profiles.Count) profiles`n`n"
    
    $readme += "<details>`n<summary>📋 Click to view all $($category.Key.ToLower()) profiles</summary>`n`n"
    
    foreach ($appType in $appTypes) {
        $appProfiles = $profiles | Where-Object { $_.AppType -eq $appType } | Sort-Object FileName
        
        if ($appProfiles.Count -gt 0) {
            $readme += "### ``$appType``  ($($appProfiles.Count) profiles)`n`n"
            
            foreach ($profile in $appProfiles) {
                $stages = $profile.Stages
                $visual = ""
                $stageNames = @("build", "linting", "unit-tests", "sca", "publish")
                
                for ($i = 0; $i -lt $stages.Count; $i++) {
                    $stage = $stages[$i]
                    $stageName = $stageNames[$i]
                    
                    if ($stage -eq "none") {
                        $visual += "[ ]"
                    } elseif ($stage -eq $stageName) {
                        $visual += "[X]"
                    } elseif ($stage -eq "all") {
                        $visual += "[A]"
                    } else {
                        $visual += "[V]"
                    }
                    
                    if ($i -lt $stages.Count - 1) { $visual += " -> " }
                }
                
                $enabledStages = @()
                for ($i = 0; $i -lt $stages.Count; $i++) {
                    if ($stages[$i] -ne "none") {
                        $enabledStages += $stages[$i]
                    }
                }
                
                $readme += "#### ``$($profile.FileName)``  `n`n"
                $readme += "``````text`n$visual`n``````  `n"
                $readme += "![Stages](<https://img.shields.io/badge/stages-$($profile.EnabledCount)-$($category.Color)>) "
                
                if ($enabledStages.Count -gt 0) {
                    $badgeText = ($enabledStages -join ', ') -replace ' ', '%20'
                    $readme += "![Enabled](https://img.shields.io/badge/enabled-$badgeText-brightgreen)  `n"
                }
                
                $readme += "`n"
            }
            
            $readme += "---`n`n"
        }
    }
    
    $readme += "</details>`n`n"
}

$readme += @"
---

## 📖 Usage Guide

### Profile Naming Convention

``````
<apptype>-<build>-<linting>-<unit-tests>-<sca>-<publish>.yaml
``````

**Stage Options:**
| Stage | Values | Description |
|-------|--------|-------------|
| build | ``build``, ``none`` | Build application |
| linting | ``linting``, ``none`` | Code quality checks |
| unit-tests | ``unit-tests``, ``none`` | Run unit tests |
| sca | ``none``, ``sonarqube``, ``trivy``, ``dependency``, ``all`` | Static code analysis |
| publish | ``publish``, ``none`` | Publish to registry |

---

## Quick Start Examples

### [BASIC] Basic: Build Only
``````yaml
extends:
  template: profiles/dotnet/dotnet-build-none-none-none-none.yaml@templates
  parameters:
    applicationFolder: 'src/MyApp'
``````

### [STANDARD] Standard: Build + Lint + Test
``````yaml
extends:
  template: profiles/dotnet/dotnet-build-linting-unit-tests-none-none.yaml@templates
  parameters:
    applicationFolder: 'src/MyApp'
    dotnetVersion: '8.0.x'
``````

### [ADVANCED] Advanced: Add Single SCA Tool
``````yaml
extends:
  template: profiles/dotnet/dotnet-build-linting-unit-tests-sonarqube-none.yaml@templates
  parameters:
    applicationFolder: 'src/MyApp'
    sonarQubeProjectKey: 'my-project'
``````

### [COMPLETE] Complete: Full Pipeline
``````yaml
extends:
  template: profiles/dotnet/dotnet-build-linting-unit-tests-all-publish.yaml@templates
  parameters:
    applicationFolder: 'src/MyApp'
    sonarQubeProjectKey: 'my-project'
    trivySeverity: 'HIGH,CRITICAL'
    acrName: 'mycompanyacr'
    imageName: 'my-app'
``````

---

## Profile Selection Guide

| Scenario | Recommended Profile | Category |
|----------|-------------------|----------|
| Quick build test | ``*-build-none-none-none-none.yaml`` | [BASIC] |
| Development phase | ``*-build-linting-none-none-none.yaml`` | [BASIC] |
| Testing phase | ``*-build-linting-unit-tests-none-none.yaml`` | [STANDARD] |
| Code review | ``*-build-linting-unit-tests-sonarqube-none.yaml`` | [ADVANCED] |
| Pre-production | ``*-build-linting-unit-tests-all-none.yaml`` | [ADVANCED] |
| Production deploy | ``*-build-linting-unit-tests-all-publish.yaml`` | [COMPLETE] |

---

## 🔧 SCA Tool Comparison

| Tool | Focus | Speed | Profile Suffix |
|------|-------|-------|----------------|
| **SonarQube** | Code quality & security | Medium | ``-sonarqube-*`` |
| **Trivy** | Vulnerability scanning | Fast | ``-trivy-*`` |
| **Dependency** | Dependency check | Medium | ``-dependency-*`` |
| **All** | Comprehensive (parallel) | Medium | ``-all-*`` |

---

## Progressive Pipeline Adoption

Start simple and add stages as your project matures:

``````
Stage 1: Build Only [BASIC]
    |
    v
Stage 2: Add Linting [BASIC]
    |
    v
Stage 3: Add Testing [STANDARD]
    |
    v
Stage 4: Add SCA [ADVANCED]
    |
    v
Stage 5: Add Publish [COMPLETE]
``````

---

## Learn More

- Template Structure Documentation
- Adding Custom Stages Guide  
- Parameter Reference Guide
- Troubleshooting Guide

---

**Last Updated:** $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')  
**Generator:** Fully Dynamic Profile Generator v2.0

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