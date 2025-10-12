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
                $relativePath = "../" + $relativePath
                
                $content += "  - template: $relativePath"
                $content += "    parameters: {}"
            }
        }
        else {
            $templatePath = $TemplateStructure[$stage]["variants"][$variant]
            
            if ($templatePath) {
                $relativePath = $templatePath -replace [regex]::Escape((Resolve-Path ".").Path), ""
                $relativePath = $relativePath.TrimStart('\', '/') -replace "\\", "/"
                $relativePath = "../" + $relativePath
                
                $content += "  - template: $relativePath"
                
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

Write-Host "[SUCCESS] All profiles generated!" -ForegroundColor Green
Write-Host ""
Write-Host "Structure:" -ForegroundColor Yellow
Write-Host "  App-Specific: templates/<apptype>/<stage>-<variant>.yaml" -ForegroundColor White
Write-Host "  Common: templates/<stage>/<stage>-<variant>.yaml" -ForegroundColor White
Write-Host "  None: templates/none/<stage>-none.yaml" -ForegroundColor White
Write-Host ""


Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "Generation Complete!" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "Total profiles generated: $totalGenerated" -ForegroundColor Green
Write-Host ""

# ============================================================================
# GENERATE README FILE
# ============================================================================
Write-Host ""
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "Generating README.md for profiles" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan

$readmePath = Join-Path $ProfilesPath "README.md"

# Collect all generated profiles grouped by app type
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

