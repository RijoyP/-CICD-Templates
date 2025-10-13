# ==============================================================================
# FILE: scripts/generate-profiles.ps1 (COMPLETE AUTO-DISCOVERY)
# ==============================================================================
# Fully dynamic profile generator with automatic stage discovery
# ONLY HARDCODED: Stage execution order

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
# ONLY HARDCODED CONFIGURATION
# ============================================================================
$stageOrder = @("build", "linting", "unit-tests", "sca", "publish")

Write-Host "[CONFIG] Stage Order: $($stageOrder -join ' -> ')" -ForegroundColor Cyan
Write-Host ""

# ============================================================================
# AUTOMATIC DISCOVERY OF FOLDER STRUCTURE
# ============================================================================

# Define special folders to exclude from app type discovery
$specialFolders = @("shared", "none", "sca", "publish")

# Discover app types (any folder not in special folders)
$appTypes = Get-ChildItem -Path $TemplatesPath -Directory | Where-Object {
    $_.Name -notin $specialFolders
} | Select-Object -ExpandProperty Name

# Determine which stages are app-specific vs common based on folder existence
$commonStages = @()
$appSpecificStages = @()

foreach ($stage in $stageOrder) {
    $stageFolderPath = Join-Path $TemplatesPath $stage
    if (Test-Path $stageFolderPath) {
        # Stage folder exists at root = common stage
        $commonStages += $stage
    }
    else {
        # No stage folder at root = app-specific stage
        $appSpecificStages += $stage
    }
}

Write-Host "[AUTO-DISCOVERED]" -ForegroundColor Green
Write-Host "  App Types: $($appTypes -join ', ')" -ForegroundColor Yellow
Write-Host "  App-Specific Stages: $($appSpecificStages -join ', ')" -ForegroundColor Yellow
Write-Host "  Common Stages: $($commonStages -join ', ')" -ForegroundColor Green
Write-Host "  Special Folders: $($specialFolders -join ', ')" -ForegroundColor Magenta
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
    
    Write-Host "  Discovering templates for: $AppType" -ForegroundColor Yellow
    
    foreach ($stageName in $stageOrder) {
        $structure[$stageName] = @{
            "variants" = @{}
            "isCommon" = $false
        }
        
        if ($stageName -in $AppSpecificStages) {
            # App-specific stage: Look in app folder
            if (Test-Path $appTypePath) {
                $stageFiles = Get-ChildItem -Path $appTypePath -Filter "$stageName-*.yaml"
                
                foreach ($templateFile in $stageFiles) {
                    if ($templateFile.BaseName -match "^$stageName-(.+)$") {
                        $variantName = $Matches[1]
                        
                        # Store the original variant name for template path
                        $structure[$stageName]["variants"][$variantName] = $templateFile.FullName
                        
                        # Determine display name
                        if ($variantName -eq $AppType) {
                            Write-Host "    [APP-MAIN] $stageName -> $variantName (will use '$stageName' in profile name)" -ForegroundColor Green
                        }
                        elseif ($variantName -eq $stageName) {
                            Write-Host "    [APP-MAIN] $stageName -> $variantName (will use '$stageName' in profile name)" -ForegroundColor Green
                        }
                        else {
                            Write-Host "    [APP-TOOL] $stageName -> $variantName" -ForegroundColor Cyan
                        }
                    }
                }
            }
            
            # Look for none template in common none/ folder
            $noneFile = Join-Path $nonePath "$stageName-none.yaml"
            if (Test-Path $noneFile) {
                $structure[$stageName]["variants"]["none"] = $noneFile
                Write-Host "    [NONE] $stageName -> none" -ForegroundColor Gray
            }
            else {
                Write-Host "    [WARN] Missing none/$stageName-none.yaml" -ForegroundColor Yellow
            }
        }
        elseif ($stageName -in $CommonStages) {
            # Common stage: Look in stage folder at root
            $stagePath = Join-Path $TemplatesPath $stageName
            $structure[$stageName]["isCommon"] = $true
            
            if (Test-Path $stagePath) {
                $stageFiles = Get-ChildItem -Path $stagePath -Filter "$stageName-*.yaml"
                
                foreach ($templateFile in $stageFiles) {
                    if ($templateFile.BaseName -match "^$stageName-(.+)$") {
                        $variantName = $Matches[1]
                        $structure[$stageName]["variants"][$variantName] = $templateFile.FullName
                        
                        if ($variantName -eq "none") {
                            Write-Host "    [NONE] $stageName -> none" -ForegroundColor Gray
                        }
                        elseif ($variantName -eq "all") {
                            Write-Host "    [COMMON-ALL] $stageName -> all" -ForegroundColor Magenta
                        }
                        else {
                            Write-Host "    [COMMON-TOOL] $stageName -> $variantName" -ForegroundColor Blue
                        }
                    }
                }
            }
        }
        
        # Validation: Ensure 'none' variant exists
        if (-not $structure[$stageName]["variants"].ContainsKey("none")) {
            Write-Host "    [ERROR] No 'none' template found for $stageName" -ForegroundColor Red
        }
    }
    
    return $structure
}


function Get-RelativePath {
    param(
        [string]$FromPath,
        [string]$ToPath
    )

    $fromUri = (New-Object System.Uri ((Resolve-Path $FromPath).Path))
    $toUri = (New-Object System.Uri ((Resolve-Path $ToPath).Path))

    if ($fromUri.Scheme -ne $toUri.Scheme) {
        # Different drives or protocols, return absolute path
        return $ToPath
    }

    $relativeUri = $fromUri.MakeRelativeUri($toUri)
    $relativePath = [System.Uri]::UnescapeDataString($relativeUri.ToString())
    $relativePath = $relativePath -replace '\\', '/'

    return $relativePath
}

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
            if ($variant -eq $AppType) {
                # Main app template (e.g., build-dotnet)
                $enabledDesc += $stage
            }
            elseif ($variant -eq $stage) {
                # Main stage template (e.g., linting-linting)
                $enabledDesc += $stage
            }
            elseif ($variant -eq "all") {
                # All variants
                $enabledDesc += "$stage(all)"
            }
            else {
                # Specific tool (e.g., stylecop, eslint)
                $enabledDesc += "$stage($variant)"
            }
        }
    }
    $description = if ($enabledDesc.Count -gt 0) { $enabledDesc -join ", " } else { "none" }
    
    $content += "# Auto-generated profile for $AppType"
    $content += "# Stages: $description"
    $content += "# Generated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
    $content += ""
    
    # Collect parameters
    $usedParameters = @{}
    
    foreach ($stage in $stageOrder) {
        $variant = $StageSelection[$stage]
        
        if (-not $variant -or $variant -eq "none") {
            continue
        }
        
        $templatePath = $TemplateStructure[$stage]["variants"][$variant]
        
        if ($templatePath) {
            $templateParams = Get-TemplateParameters -FilePath $templatePath
            
            foreach ($param in $templateParams) {
                $paramName = $param.name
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
    
    # Parameters section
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
            $noneTemplate = $TemplateStructure[$stage]["variants"]["none"]
            Write-Host "noneTemplate '$noneTemplate' variants '$variant'" -ForegroundColor Gray
            if ($noneTemplate) {
                $templateRelativePath = Get-RelativePath -FromPath $profileDir -ToPath $noneTemplate
                $templateRelativePath = $templateRelativePath -replace '\\', '/'
                Write-Host "Using nonetemplate: $templateRelativePath" -ForegroundColor Gray
                $content += "  - template: $templateRelativePath"
                $content += "    parameters: {}"
            }
        }
        else {
            $templatePath = $TemplateStructure[$stage]["variants"][$variant]
            Write-Host "templatePath '$templatePath' variants '$variant'" -ForegroundColor Gray
            if ($templatePath) {
                # Calculate relative path from profile location to template
                # Profile is at: apps/profiles/<apptype>/<profile>.yaml
                # Template is at: apps/templates/...
                # So we need: ../../templates/...
                $templateRelativePath = Get-RelativePath -FromPath $profileDir -ToPath $templatePath
                $templateRelativePath = $templateRelativePath -replace '\\', '/'
                Write-Host "Using template: $templateRelativePath" -ForegroundColor Gray
                $content += "  - template: $templateRelativePath"
                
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

# ============================================================================
# MAIN EXECUTION
# ============================================================================

if (-not (Test-Path $ProfilesPath)) {
    New-Item -ItemType Directory -Path $ProfilesPath -Force | Out-Null
}

if ($appTypes.Count -eq 0) {
    Write-Error "No app type directories found in $TemplatesPath"
    exit 1
}

$totalGenerated = 0

foreach ($appType in $appTypes) {
    Write-Host "=========================================" -ForegroundColor Cyan
    Write-Host "Processing: $appType" -ForegroundColor Cyan
    Write-Host "=========================================" -ForegroundColor Cyan
    
    # Discover template structure
    $templateStructure = Get-AppTemplateStructure `
        -AppType $appType `
        -TemplatesPath $TemplatesPath `
        -AppSpecificStages $appSpecificStages `
        -CommonStages $commonStages
    
    # Collect parameters
    Write-Host ""
    Write-Host "  Collecting parameters..." -ForegroundColor Yellow
    $allParameters = @{}
    
    foreach ($stage in $stageOrder) {
        foreach ($variant in $templateStructure[$stage]["variants"].Keys) {
            if ($variant -eq "none") { continue }
            
            $templatePath = $templateStructure[$stage]["variants"][$variant]
            $params = Get-TemplateParameters -FilePath $templatePath
            
            foreach ($p in $params) {
                $paramKey = "$stage-$variant-$($p.name)"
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
    
    # Build variant options
    Write-Host ""
    Write-Host "  Building stage variant options..." -ForegroundColor Yellow
    
    $stageOptions = @{}
    foreach ($stage in $stageOrder) {
        $options = @("none")
        
        foreach ($variant in $templateStructure[$stage]["variants"].Keys) {
            if ($variant -ne "none") {
                $options += $variant
            }
        }
        
        $stageOptions[$stage] = $options
        $stageType = if ($templateStructure[$stage]["isCommon"]) { "COMMON" } else { "APP" }
        Write-Host "    [$stageType] $stage`: $($options -join ', ')" -ForegroundColor Cyan
    }
    
    # Generate profiles
    Write-Host ""
    Write-Host "  Generating profiles..." -ForegroundColor Yellow
    
    $appProfilePath = Join-Path $ProfilesPath $appType
    if (-not (Test-Path $appProfilePath)) {
        New-Item -ItemType Directory -Path $appProfilePath -Force | Out-Null
    }
    
    $profileCount = 0
    
    function Generate-Combinations {
        param(
            [int]$StageIndex,
            [hashtable]$CurrentSelection
        )
        
        if ($StageIndex -ge $stageOrder.Count) {
            $script:profileCount++
            
            # Build filename with proper naming
            $nameParts = @($appType)
            foreach ($stage in $stageOrder) {
                $variant = $CurrentSelection[$stage]
                
                # Determine what to put in the filename
                if ($variant -eq "none") {
                    # Use "none" for skipped stages
                    $nameParts += "none"
                }
                elseif ($variant -eq $AppType) {
                    # If variant matches app type (e.g., build-dotnet), use stage name
                    $nameParts += $stage
                }
                elseif ($variant -eq $stage) {
                    # If variant matches stage name (e.g., linting-linting), use stage name
                    $nameParts += $stage
                }
                elseif ($variant -eq "all") {
                    # Use "all" for all variants
                    $nameParts += "all"
                }
                else {
                    # Use the tool name (e.g., stylecop, eslint, sonarqube)
                    $nameParts += $variant
                }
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
            
            if ($profileCount % 100 -eq 0) {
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


# ============================================================================
# GENERATE PROFILES README
# ============================================================================

Write-Host "Generating Profiles README..." -ForegroundColor Yellow

$readmePath = Join-Path $ProfilesPath "README.md"
$readmeTemplatePath = Join-Path $PSScriptRoot "README-template.md"

# Calculate statistics
$profileStats = @{}
$complexityStats = @{
    "Basic" = 0
    "Standard" = 0
    "Advanced" = 0
    "Complete" = 0
}

foreach ($appType in $appTypes) {
    $appProfilePath = Join-Path $ProfilesPath $appType
    if (Test-Path $appProfilePath) {
        $profiles = Get-ChildItem -Path $appProfilePath -Filter "*.yaml"
        $profileStats[$appType] = $profiles.Count
        
        foreach ($profile in $profiles) {
            # Count enabled stages (not 'none')
            $parts = $profile.BaseName -split "-"
            $enabledCount = ($parts[1..($parts.Length-1)] | Where-Object { $_ -ne "none" }).Count
            
            if ($enabledCount -le 2) {
                $complexityStats["Basic"]++
            }
            elseif ($enabledCount -eq 3) {
                $complexityStats["Standard"]++
            }
            elseif ($enabledCount -eq 4) {
                $complexityStats["Advanced"]++
            }
            else {
                $complexityStats["Complete"]++
            }
        }
    }
}

# Check if template exists, otherwise use embedded template
if (Test-Path $readmeTemplatePath) {
    $readmeContent = Get-Content $readmeTemplatePath -Raw
}
else {
    # Use the embedded README template from profiles_readme artifact
    # For now, generate a simplified version
    $readmeContent = "# Azure DevOps Pipeline Profiles - Quick Reference`n`n"
    $readmeContent += "**Generated**: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')  `n"
    $readmeContent += "**Total Profiles**: **$totalGenerated**`n`n"
    $readmeContent += "---`n`n"
    $readmeContent += "## Profile Statistics`n`n"
    $readmeContent += "``````"
    $readmeContent += "`nTotal Profiles: $totalGenerated`n`n"
    $readmeContent += "Per App Type:`n"
    
    foreach ($appType in ($appTypes | Sort-Object)) {
        $count = if ($profileStats.ContainsKey($appType)) { $profileStats[$appType] } else { 0 }
        $readmeContent += "`n  $($appType): $count profiles"
    }
    
    $readmeContent += @"

`n
By Complexity:
  Basic (1-2 stages):     $($complexityStats["Basic"]) profiles
  Standard (3 stages):    $($complexityStats["Standard"]) profiles
  Advanced (4 stages):    $($complexityStats["Advanced"]) profiles
  Complete (5 stages):    $($complexityStats["Complete"]) profiles
``````

---

##  Quick Profile Selection

### By Development Stage

| Stage | Profile Pattern | Example |
|-------|----------------|---------|
| **PR Review** | ``*-build-linting-none-none-none.yaml`` | Fast code quality check# ==============================================================================
# FILE: scripts/generate-profiles.ps1 (COMPLETE AUTO-DISCOVERY)
# ==============================================================================
# Fully dynamic profile generator with automatic stage discovery
# ONLY HARDCODED: Stage execution order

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
# ONLY HARDCODED CONFIGURATION
# ============================================================================
$stageOrder = @("build", "linting", "unit-tests", "sca", "publish")

Write-Host "[CONFIG] Stage Order: $($stageOrder -join ' -> ')" -ForegroundColor Cyan
Write-Host ""

# ============================================================================
# AUTOMATIC DISCOVERY OF FOLDER STRUCTURE
# ============================================================================

# Define special folders to exclude from app type discovery
$specialFolders = @("shared", "none", "sca", "publish")

# Discover app types (any folder not in special folders)
$appTypes = Get-ChildItem -Path $TemplatesPath -Directory | Where-Object {
    $_.Name -notin $specialFolders
} | Select-Object -ExpandProperty Name

# Determine which stages are app-specific vs common based on folder existence
$commonStages = @()
$appSpecificStages = @()

foreach ($stage in $stageOrder) {
    $stageFolderPath = Join-Path $TemplatesPath $stage
    if (Test-Path $stageFolderPath) {
        # Stage folder exists at root = common stage
        $commonStages += $stage
    }
    else {
        # No stage folder at root = app-specific stage
        $appSpecificStages += $stage
    }
}

Write-Host "[AUTO-DISCOVERED]" -ForegroundColor Green
Write-Host "  App Types: $($appTypes -join ', ')" -ForegroundColor Yellow
Write-Host "  App-Specific Stages: $($appSpecificStages -join ', ')" -ForegroundColor Yellow
Write-Host "  Common Stages: $($commonStages -join ', ')" -ForegroundColor Green
Write-Host "  Special Folders: $($specialFolders -join ', ')" -ForegroundColor Magenta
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
    
    Write-Host "  Discovering templates for: $AppType" -ForegroundColor Yellow
    
    foreach ($stageName in $stageOrder) {
        $structure[$stageName] = @{
            "variants" = @{}
            "isCommon" = $false
        }
        
        if ($stageName -in $AppSpecificStages) {
            # App-specific stage: Look in app folder
            if (Test-Path $appTypePath) {
                $stageFiles = Get-ChildItem -Path $appTypePath -Filter "$stageName-*.yaml"
                
                foreach ($templateFile in $stageFiles) {
                    if ($templateFile.BaseName -match "^$stageName-(.+)$") {
                        $variantName = $Matches[1]
                        
                        # Store the original variant name for template path
                        $structure[$stageName]["variants"][$variantName] = $templateFile.FullName
                        
                        # Determine display name
                        if ($variantName -eq $AppType) {
                            Write-Host "    [APP-MAIN] $stageName -> $variantName (will use '$stageName' in profile name)" -ForegroundColor Green
                        }
                        elseif ($variantName -eq $stageName) {
                            Write-Host "    [APP-MAIN] $stageName -> $variantName (will use '$stageName' in profile name)" -ForegroundColor Green
                        }
                        else {
                            Write-Host "    [APP-TOOL] $stageName -> $variantName" -ForegroundColor Cyan
                        }
                    }
                }
            }
            
            # Look for none template in common none/ folder
            $noneFile = Join-Path $nonePath "$stageName-none.yaml"
            if (Test-Path $noneFile) {
                $structure[$stageName]["variants"]["none"] = $noneFile
                Write-Host "    [NONE] $stageName -> none" -ForegroundColor Gray
            }
            else {
                Write-Host "    [WARN] Missing none/$stageName-none.yaml" -ForegroundColor Yellow
            }
        }
        elseif ($stageName -in $CommonStages) {
            # Common stage: Look in stage folder at root
            $stagePath = Join-Path $TemplatesPath $stageName
            $structure[$stageName]["isCommon"] = $true
            
            if (Test-Path $stagePath) {
                $stageFiles = Get-ChildItem -Path $stagePath -Filter "$stageName-*.yaml"
                
                foreach ($templateFile in $stageFiles) {
                    if ($templateFile.BaseName -match "^$stageName-(.+)$") {
                        $variantName = $Matches[1]
                        $structure[$stageName]["variants"][$variantName] = $templateFile.FullName
                        
                        if ($variantName -eq "none") {
                            Write-Host "    [NONE] $stageName -> none" -ForegroundColor Gray
                        }
                        elseif ($variantName -eq "all") {
                            Write-Host "    [COMMON-ALL] $stageName -> all" -ForegroundColor Magenta
                        }
                        else {
                            Write-Host "    [COMMON-TOOL] $stageName -> $variantName" -ForegroundColor Blue
                        }
                    }
                }
            }
        }
        
        # Validation: Ensure 'none' variant exists
        if (-not $structure[$stageName]["variants"].ContainsKey("none")) {
            Write-Host "    [ERROR] No 'none' template found for $stageName" -ForegroundColor Red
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
    
    # Build description
    $enabledDesc = @()
    foreach ($stage in $stageOrder) {
        $variant = $StageSelection[$stage]
        if ($variant -and $variant -ne "none") {
            if ($variant -eq $AppType) {
                # Main app template (e.g., build-dotnet)
                $enabledDesc += $stage
            }
            elseif ($variant -eq $stage) {
                # Main stage template (e.g., linting-linting)
                $enabledDesc += $stage
            }
            elseif ($variant -eq "all") {
                # All variants
                $enabledDesc += "$stage(all)"
            }
            else {
                # Specific tool (e.g., stylecop, eslint)
                $enabledDesc += "$stage($variant)"
            }
        }
    }
    $description = if ($enabledDesc.Count -gt 0) { $enabledDesc -join ", " } else { "none" }
    
    $content += "# Auto-generated profile for $AppType"
    $content += "# Stages: $description"
    $content += "# Generated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
    $content += ""
    
    # Collect parameters
    $usedParameters = @{}
    
    foreach ($stage in $stageOrder) {
        $variant = $StageSelection[$stage]
        
        if (-not $variant -or $variant -eq "none") {
            continue
        }
        
        $templatePath = $TemplateStructure[$stage]["variants"][$variant]
        
        if ($templatePath) {
            $templateParams = Get-TemplateParameters -FilePath $templatePath
            
            foreach ($param in $templateParams) {
                $paramName = $param.name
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
    
    # Parameters section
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
            $noneTemplate = $TemplateStructure[$stage]["variants"]["none"]
            if ($noneTemplate) {
                $relativePath = $noneTemplate -replace [regex]::Escape((Resolve-Path ".").Path), ""
                $relativePath = $relativePath.TrimStart('\', '/') -replace "\\", "/"
                $relativePath = "../../" + $relativePath

                Write-Host "3" $relativePath

                $content += "  - template: $relativePath"
                Write-Host "3" $content
                $content += "    parameters: {}"
            }
        }
        else {
            $templatePath = $TemplateStructure[$stage]["variants"][$variant]
            
            if ($templatePath) {
                $relativePath = $templatePath -replace [regex]::Escape((Resolve-Path ".").Path), ""
                $relativePath = $relativePath.TrimStart('\', '/') -replace "\\", "/"
                $relativePath = "../../" + $relativePath

                Write-Host "4" $relativePath
                $content += "  - template: $relativePath"
                Write-Host "4" $content
                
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

# ============================================================================
# MAIN EXECUTION
# ============================================================================

if (-not (Test-Path $ProfilesPath)) {
    New-Item -ItemType Directory -Path $ProfilesPath -Force | Out-Null
}

if ($appTypes.Count -eq 0) {
    Write-Error "No app type directories found in $TemplatesPath"
    exit 1
}

$totalGenerated = 0

foreach ($appType in $appTypes) {
    Write-Host "=========================================" -ForegroundColor Cyan
    Write-Host "Processing: $appType" -ForegroundColor Cyan
    Write-Host "=========================================" -ForegroundColor Cyan
    
    # Discover template structure
    $templateStructure = Get-AppTemplateStructure `
        -AppType $appType `
        -TemplatesPath $TemplatesPath `
        -AppSpecificStages $appSpecificStages `
        -CommonStages $commonStages
    
    # Collect parameters
    Write-Host ""
    Write-Host "  Collecting parameters..." -ForegroundColor Yellow
    $allParameters = @{}
    
    foreach ($stage in $stageOrder) {
        foreach ($variant in $templateStructure[$stage]["variants"].Keys) {
            if ($variant -eq "none") { continue }
            
            $templatePath = $templateStructure[$stage]["variants"][$variant]
            $params = Get-TemplateParameters -FilePath $templatePath
            
            foreach ($p in $params) {
                $paramKey = "$stage-$variant-$($p.name)"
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
    
    # Build variant options
    Write-Host ""
    Write-Host "  Building stage variant options..." -ForegroundColor Yellow
    
    $stageOptions = @{}
    foreach ($stage in $stageOrder) {
        $options = @("none")
        
        foreach ($variant in $templateStructure[$stage]["variants"].Keys) {
            if ($variant -ne "none") {
                $options += $variant
            }
        }
        
        $stageOptions[$stage] = $options
        $stageType = if ($templateStructure[$stage]["isCommon"]) { "COMMON" } else { "APP" }
        Write-Host "    [$stageType] $stage`: $($options -join ', ')" -ForegroundColor Cyan
    }
    
    # Generate profiles
    Write-Host ""
    Write-Host "  Generating profiles..." -ForegroundColor Yellow
    
    $appProfilePath = Join-Path $ProfilesPath $appType
    if (-not (Test-Path $appProfilePath)) {
        New-Item -ItemType Directory -Path $appProfilePath -Force | Out-Null
    }
    
    $profileCount = 0
    
    function Generate-Combinations {
        param(
            [int]$StageIndex,
            [hashtable]$CurrentSelection
        )
        
        if ($StageIndex -ge $stageOrder.Count) {
            $script:profileCount++
            
            # Build filename with proper naming
            $nameParts = @($appType)
            foreach ($stage in $stageOrder) {
                $variant = $CurrentSelection[$stage]
                
                # Determine what to put in the filename
                if ($variant -eq "none") {
                    # Use "none" for skipped stages
                    $nameParts += "none"
                }
                elseif ($variant -eq $AppType) {
                    # If variant matches app type (e.g., build-dotnet), use stage name
                    $nameParts += $stage
                }
                elseif ($variant -eq $stage) {
                    # If variant matches stage name (e.g., linting-linting), use stage name
                    $nameParts += $stage
                }
                elseif ($variant -eq "all") {
                    # Use "all" for all variants
                    $nameParts += "all"
                }
                else {
                    # Use the tool name (e.g., stylecop, eslint, sonarqube)
                    $nameParts += $variant
                }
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
            
            if ($profileCount % 100 -eq 0) {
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
    
    Generate-Combinations -StageIndex 0 -CurrentSelection @{}
    
    Write-Host ""
    Write-Host "  [COMPLETE] Generated $profileCount profiles for $appType" -ForegroundColor Green
    $totalGenerated += $profileCount
    Write-Host ""
}

| **PR Review** | ``*-build-linting-none-none-none.yaml`` | Fast code quality check |
| **Feature Branch** | ``*-build-linting-unit-tests-none-none.yaml`` | Full validation |
| **Main/Develop** | ``*-build-linting-unit-tests-sonarqube-none.yaml`` | + Security analysis |
| **Production** | ``*-build-linting-unit-tests-all-all.yaml`` | Complete pipeline |

---

##  Profile Naming Convention

``````
<apptype>-<build>-<linting>-<unit-tests>-<sca>-<publish>.yaml
``````

**Available Options**:
- **build**: ``build``, ``none``
- **linting**: ``linting``, tool name (``stylecop``, ``eslint``, ``checkstyle``), ``none``
- **unit-tests**: ``unit-tests``, ``none``
- **sca**: ``sonarqube``, ``trivy``, ``all``, ``none``
- **publish**: ``all``, ``build-image``, ``scan-image``, ``push-acr``, ``simple``, ``none``

---

## 🚀 Quick Start Examples

### .NET Application

``````yaml
# Basic: Build + Linting
extends:
  template: profiles/dotnet/dotnet-build-linting-none-none-none.yaml@templates
  parameters:
    applicationFolder: 'src/MyApp'
    dotnetVersion: '8.0.x'
``````

``````yaml
# Full Pipeline
extends:
  template: profiles/dotnet/dotnet-build-linting-unit-tests-sonarqube-all.yaml@templates
  parameters:
    applicationFolder: 'src/MyApp'
    dotnetVersion: '8.0.x'
    sonarQubeProjectKey: 'my-project'
    sonarQubeProjectName: 'My Project'
    imageName: 'my-app'
    acrName: 'mycompanyacr'
    acrServiceConnection: 'acr-connection'
``````

### React Application

``````yaml
# Basic: Build + ESLint
extends:
  template: profiles/react/react-build-eslint-none-none-none.yaml@templates
  parameters:
    applicationFolder: 'src/my-react-app'
    nodeVersion: '20.x'
``````

``````yaml
# Full Pipeline
extends:
  template: profiles/react/react-build-linting-unit-tests-sonarqube-all.yaml@templates
  parameters:
    applicationFolder: 'src/my-react-app'
    nodeVersion: '20.x'
    sonarQubeProjectKey: 'my-react-app'
    sonarQubeProjectName: 'My React App'
    imageName: 'my-react-app'
    acrName: 'mycompanyacr'
    acrServiceConnection: 'acr-connection'
``````

### Java Application

``````yaml
# Basic: Build + Checkstyle
extends:
  template: profiles/java/java-build-checkstyle-none-none-none.yaml@templates
  parameters:
    applicationFolder: 'src/my-java-app'
    javaVersion: '17'
``````

``````yaml
# Full Pipeline
extends:
  template: profiles/java/java-build-linting-unit-tests-all-all.yaml@templates
  parameters:
    applicationFolder: 'src/my-java-app'
    javaVersion: '17'
    sonarQubeProjectKey: 'my-java-app'
    sonarQubeProjectName: 'My Java App'
    imageName: 'my-java-app'
    acrName: 'mycompanyacr'
    acrServiceConnection: 'acr-connection'
``````

---

##  Common Required Parameters

### All Profiles
- ``applicationFolder``: Path to your application code
- ``vmImage``: Azure agent image (default: ``ubuntu-latest``)

### .NET Profiles
- ``dotnetVersion``: .NET SDK version (e.g., ``8.0.x``)

### React Profiles
- ``nodeVersion``: Node.js version (e.g., ``20.x``)

### Java Profiles
- ``javaVersion``: Java version (e.g., ``17``)

### Profiles with SonarQube
- ``sonarQubeProjectKey``: Your SonarQube project key
- ``sonarQubeProjectName``: Your SonarQube project name
- ``sonarQubeServiceConnection``: Service connection name (default: ``SonarQube``)

### Profiles with Docker Publishing
- ``imageName``: Docker image name
- ``imageTag``: Docker image tag (default: ``)
- ``acrName``: Azure Container Registry name
- ``acrServiceConnection``: ACR service connection name

### Profiles with Trivy Scanning
- ``trivySeverity``: Severity levels (default: ``HIGH,CRITICAL``)
- ``trivyExitCode``: Exit code on vulnerabilities (default: ``0``)
- ``trivyIgnoreUnfixed``: Ignore unfixed vulnerabilities (default: ``false``)

---

##  Optional Parameters

### Build Configuration
- ``buildConfiguration``: Build configuration (default: ``Release``)
- ``treatWarningsAsErrors``: Fail on warnings (default: ``false``)

### Linting Configuration
- ``eslintMaxWarnings``: Max ESLint warnings (default: ``0``)
- ``formatVerifyOnly``: Only verify formatting (default: ``true``)

### Docker Configuration
- ``dockerfilePath``: Path to Dockerfile (default: ``Dockerfile``)
- ``buildArgs``: Docker build arguments
- ``additionalTags``: Additional image tags (default: ``latest``)

### Security Configuration
- ``scanPath``: Path to scan (default: ``.``)
- ``trivyTimeout``: Trivy scan timeout (default: ``10m``)

---

##  Browse All Profiles

To see all available profiles for your app type:

``````bash
# List all .NET profiles
ls profiles/dotnet/

# List all React profiles
ls profiles/react/

# List all Java profiles
ls profiles/java/
``````

---

##  Support

### Need a Custom Profile?
1. Check if templates exist for your requirements
2. Run: ``.\scripts\generate-profiles.ps1 -Force``
3. New profiles generated automatically!

### Missing Parameters?
All parameters have sensible defaults. Override only what you need.

### Service Connection Issues?
Ensure Azure DevOps service connections are configured:
- SonarQube connection for SCA profiles
- ACR connection for Docker publishing profiles

---

##  Detailed Documentation

For comprehensive parameter documentation and advanced scenarios, see:
- **Full README**: ``README-FULL.md`` (detailed parameter reference)
- **Template Documentation**: ``../templates/README.md``
- **Generator Script**: ``../scripts/generate-profiles.ps1``

---

**🎉 Ready to Go!**

1. Choose your profile from the list above
2. Copy the example
3. Update parameters for your application
4. Commit ``azure-pipelines.yml``
5. Watch your pipeline run!

For questions or issues, contact your DevOps team.
"@
}

# Write README
$utf8NoBom = New-Object System.Text.UTF8Encoding $false
[System.IO.File]::WriteAllText($readmePath, $readmeContent, $utf8NoBom)

Write-Host "  [COMPLETE] README generated at: $readmePath" -ForegroundColor Green

# Generate detailed profile list per app type
Write-Host ""
Write-Host "Generating detailed profile lists..." -ForegroundColor Yellow

foreach ($appType in $appTypes) {
    $appProfilePath = Join-Path $ProfilesPath $appType
    if (-not (Test-Path $appProfilePath)) { continue }
    
    $appReadmePath = Join-Path $appProfilePath "README.md"
    $profiles = Get-ChildItem -Path $appProfilePath -Filter "*.yaml" | Sort-Object Name
    
    if ($profiles.Count -eq 0) { continue }
    
    $appReadmeContent = "# $($appType.ToUpper()) Pipeline Profiles`n`n"
    $appReadmeContent += "**Total Profiles**: $($profiles.Count)  `n"
    $appReadmeContent += "**Generated**: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')`n`n"
    $appReadmeContent += "---`n`n"
    $appReadmeContent += "## Available Profiles`n`n"
    
    # Group profiles by complexity
    $profilesByComplexity = @{
        "Basic" = @()
        "Standard" = @()
        "Advanced" = @()
        "Complete" = @()
    }
    
    foreach ($profile in $profiles) {
        $parts = $profile.BaseName -split "-"
        $enabledCount = ($parts[1..($parts.Length-1)] | Where-Object { $_ -ne "none" }).Count
        
        $profileInfo = @{
            "Name" = $profile.Name
            "BaseName" = $profile.BaseName
            "Parts" = $parts
            "EnabledCount" = $enabledCount
        }
        
        if ($enabledCount -le 2) {
            $profilesByComplexity["Basic"] += $profileInfo
        }
        elseif ($enabledCount -eq 3) {
            $profilesByComplexity["Standard"] += $profileInfo
        }
        elseif ($enabledCount -eq 4) {
            $profilesByComplexity["Advanced"] += $profileInfo
        }
        else {
            $profilesByComplexity["Complete"] += $profileInfo
        }
    }
    
    # Generate sections
    $categories = @(
        @{ Name = "Basic"; Icon = ""; Description = "Fast CI - Build and basic checks" }
        @{ Name = "Standard"; Icon = ""; Description = "Development - Build, Linting, Tests" }
        @{ Name = "Advanced"; Icon = ""; Description = "Security - Adds SCA scanning" }
        @{ Name = "Complete"; Icon = ""; Description = "Production - Full pipeline with Docker" }
    )
    
    foreach ($category in $categories) {
        $categoryProfiles = $profilesByComplexity[$category.Name]
        
        if ($categoryProfiles.Count -eq 0) { continue }
        
        $appReadmeContent += "`n### $($category.Icon) $($category.Name) ($($categoryProfiles.Count) profiles)`n"
        $appReadmeContent += "> $($category.Description)`n`n"
        $appReadmeContent += "| Profile | Stages | Description |`n"
        $tableSeparator = "|---------|--------|-------------|"
        $appReadmeContent += "$tableSeparator`n"
        
        foreach ($profileInfo in $categoryProfiles) {
            $parts = $profileInfo.Parts
            $stageNames = @("build", "linting", "unit-tests", "sca", "publish")
            $stageDesc = @()
            
            for ($i = 1; $i -lt $parts.Count; $i++) {
                if ($parts[$i] -ne "none") {
                    $stageDesc += "$($stageNames[$i-1]):$($parts[$i])"
                }
            }
            
            $description = if ($stageDesc.Count -gt 0) { $stageDesc -join ", " } else { "Minimal pipeline" }
            $appReadmeContent += "`n| ``$($profileInfo.Name)`` | $($profileInfo.EnabledCount) | $description |"
        }
        
        $appReadmeContent += "`n"
    }
    
    # Add usage example
    $exampleProfile = $profiles[0].Name
    $appReadmeContent += "`n---`n`n"
    $appReadmeContent += "## Usage Example`n`n"
    $appReadmeContent += "``````yaml`n"
    $appReadmeContent += "# File: azure-pipelines.yml`n`n"
    $appReadmeContent += "extends:`n"
    $appReadmeContent += "  template: profiles/$appType/$exampleProfile@templates`n"
    $appReadmeContent += "  parameters:`n"
    $appReadmeContent += "    applicationFolder: 'src/MyApp'`n"
    
    if ($appType -eq "dotnet") {
        $appReadmeContent += "    dotnetVersion: '8.0.x'`n"
    }
    elseif ($appType -eq "react") {
        $appReadmeContent += "    nodeVersion: '20.x'`n"
    }
    elseif ($appType -eq "java") {
        $appReadmeContent += "    javaVersion: '17'`n"
    }
    
    $appReadmeContent += "    # Add more parameters as needed`n"
    $appReadmeContent += "``````"
    $appReadmeContent += "`n`n---`n`n"
    $appReadmeContent += "## Profile Naming`n`n"
    $appReadmeContent += "``````"
    $appReadmeContent += "`n$appType-<build>-<linting>-<unit-tests>-<sca>-<publish>.yaml`n"
    $appReadmeContent += "``````"
    $appReadmeContent += "`n`n**Stage Options**:`n"
    
    # Add stage options
    if ($appType -eq "dotnet") {
        $appReadmeContent += "`n- **linting**: ``linting`` (all), ``stylecop``, ``roslyn``, ``dotnet-format``, ``none```n"
    }
    elseif ($appType -eq "react") {
        $appReadmeContent += "`n- **linting**: ``linting`` (all), ``eslint``, ``prettier``, ``stylelint``, ``none```n"
    }
    elseif ($appType -eq "java") {
        $appReadmeContent += "`n- **linting**: ``linting`` (all), ``checkstyle``, ``pmd``, ``spotbugs``, ``none```n"
    }
    
    $appReadmeContent += "- **sca**: ``sonarqube``, ``trivy``, ``all``, ``none```n"
    $appReadmeContent += "- **publish**: ``all``, ``build-image``, ``scan-image``, ``push-acr``, ``simple``, ``none```n"
    $appReadmeContent += "`n---`n`n"
    $appReadmeContent += "## Quick Selection`n`n"
    $appReadmeContent += "| Use Case | Recommended Profile |`n"
    $quickTableSeparator = "|----------|-------------------|"
    $appReadmeContent += "$quickTableSeparator`n"
    $appReadmeContent += "| PR Validation | ``$appType-build-linting-none-none-none.yaml`` |`n"
    $appReadmeContent += "| Feature Branch | ``$appType-build-linting-unit-tests-none-none.yaml`` |`n"
    $appReadmeContent += "| Main Branch | ``$appType-build-linting-unit-tests-sonarqube-none.yaml`` |`n"
    $appReadmeContent += "| Production | ``$appType-build-linting-unit-tests-all-all.yaml`` |`n"
    $appReadmeContent += "`n---`n`n"
    $appReadmeContent += "For detailed parameter documentation, see the main README: ``../README.md```n"
    
    # Write app-specific README
    [System.IO.File]::WriteAllText($appReadmePath, $appReadmeContent, $utf8NoBom)
    Write-Host "  [COMPLETE] $appType README generated" -ForegroundColor Green
}

Write-Host ""
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "[SUCCESS] All profiles and documentation generated!" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Structure:" -ForegroundColor Yellow
Write-Host "  App-Specific: templates/<apptype>/<stage>-<variant>.yaml" -ForegroundColor White
Write-Host "  Common: templates/<stage>/<stage>-<variant>.yaml" -ForegroundColor White
Write-Host "  None: templates/none/<stage>-none.yaml" -ForegroundColor White
Write-Host ""

