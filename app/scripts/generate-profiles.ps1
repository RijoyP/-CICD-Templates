# scripts/generate-profiles.ps1
# Generates Azure DevOps pipeline profiles by reading parameters from stage templates

param(
    [string]$TemplatesPath = "./templates",
    [string]$ProfilesPath = "./profiles",
    [switch]$Force
)

# Define application types
$appTypes = @("react", "dotnet", "java", "node")

# Define stages in order
$stageOrder = @("build", "linting", "unit-tests", "sca", "publish")

# Stage naming mappings for file lookups
$stageFileMapping = @{
    "build" = "build"
    "linting" = "linting"
    "unit-tests" = "unit-tests"
    "sca" = "sca"
    "publish" = "publish"
}

# Function to extract parameters from a YAML template file
function Get-StageParameters {
    param(
        [string]$FilePath
    )
    
    $params = @()
    
    if (-not (Test-Path $FilePath)) {
        Write-Host "  [WARN] File not found: $FilePath" -ForegroundColor Yellow
        return $params
    }
    
    $content = Get-Content $FilePath -Raw
    $lines = Get-Content $FilePath
    
    $insideParameters = $false
    $parameterBlock = @()
    
    foreach ($line in $lines) {
        $trimmed = $line.Trim()
        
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
            # Match "- name: paramName"
            if ($trimmed -match "^-\s*name:\s*(\w+)") {
                $paramName = $Matches[1]
                $paramType = "string"  # default
                $paramDefault = ""
                
                # Look ahead for type and default
                $paramBlock = @{
                    "name" = $paramName
                    "type" = $paramType
                    "default" = $paramDefault
                }
                
                $params += $paramBlock
            }
            # Capture type
            elseif ($trimmed -match "^\s*type:\s*(\w+)") {
                if ($params.Count -gt 0) {
                    $params[-1]["type"] = $Matches[1]
                }
            }
            # Capture default value
            elseif ($trimmed -match "^\s*default:\s*[""']?([^""']*)[""']?") {
                if ($params.Count -gt 0) {
                    $params[-1]["default"] = $Matches[1]
                }
            }
        }
    }
    
    return $params
}

# Function to get stage template path
function Get-StageTemplatePath {
    param(
        [string]$AppType,
        [string]$Stage
    )
    
    $stageName = $stageFileMapping[$Stage]
    
    # Special handling for SCA and Publish (shared across app types)
    if ($Stage -eq "sca" -or $Stage -eq "publish") {
        return Join-Path $TemplatesPath "$stageName-stage.yaml"
    }
    
    # App-specific stages
    return Join-Path $TemplatesPath $AppType "$stageName-$AppType.yaml"
}

# Function to generate profile content
function Generate-ProfileContent {
    param(
        [string]$AppType,
        [hashtable]$StageConfig,
        [hashtable]$AllParameters
    )
    
    $content = @()
    
    # Header comment
    $enabledStages = ($StageConfig.Keys | Where-Object { $StageConfig[$_] -eq $true }) -join ", "
    if ([string]::IsNullOrEmpty($enabledStages)) {
        $enabledStages = "build only"
    }
    
    $content += "# Auto-generated profile for $AppType"
    $content += "# Enabled stages: $enabledStages"
    $content += "# Generated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
    $content += ""
    
    # Parameters section
    $content += "parameters:"
    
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
    
    $content += ""
    
    # Stages section
    $content += "stages:"
    
    foreach ($stage in $stageOrder) {
        $templatePath = Get-StageTemplatePath -AppType $AppType -Stage $stage
        
        if ($StageConfig[$stage]) {
            # Stage is enabled - include the actual template
            $relativeTemplatePath = $templatePath -replace [regex]::Escape((Resolve-Path ".").Path + "\"), ""
            $relativeTemplatePath = $relativeTemplatePath -replace "\\", "/"
            $relativeTemplatePath = "../" + $relativeTemplatePath
            
            $content += "  - template: $relativeTemplatePath"
            
            # Get parameters for this stage
            $stageParams = Get-StageParameters -FilePath $templatePath
            
            if ($stageParams.Count -gt 0) {
                $content += "    parameters:"
                foreach ($param in $stageParams) {
                    $paramName = $param.name
                    $content += "      $paramName`: `${{ parameters.$paramName }}"
                }
            }
            else {
                $content += "    parameters: {}"
            }
        }
        else {
            # Stage is disabled - include none template
            $content += "  - template: ../templates/$stage-none.yaml"
            $content += "    parameters: {}"
        }
    }
    
    return ($content -join "`n")
}

# Main execution
Write-Host ""
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "Azure DevOps Profile Generator" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

# Create profiles directory if it doesn't exist
if (-not (Test-Path $ProfilesPath)) {
    New-Item -ItemType Directory -Path $ProfilesPath -Force | Out-Null
    Write-Host "[CREATE] Profiles directory: $ProfilesPath" -ForegroundColor Green
}

$totalGenerated = 0
$profileReport = @()

# Process each app type
foreach ($appType in $appTypes) {
    Write-Host ""
    Write-Host "Processing: $appType" -ForegroundColor Yellow
    Write-Host "-----------------------------------------" -ForegroundColor Yellow
    
    # Create app-specific profiles directory
    $appProfilePath = Join-Path $ProfilesPath $appType
    if (-not (Test-Path $appProfilePath)) {
        New-Item -ItemType Directory -Path $appProfilePath -Force | Out-Null
    }
    
    # Collect all parameters from all stage templates for this app type
    $allParameters = @{}
    
    foreach ($stage in $stageOrder) {
        $templatePath = Get-StageTemplatePath -AppType $appType -Stage $stage
        
        if (Test-Path $templatePath) {
            Write-Host "  [READ] $templatePath" -ForegroundColor Gray
            $stageParams = Get-StageParameters -FilePath $templatePath
            
            foreach ($param in $stageParams) {
                $paramName = $param.name
                if (-not $allParameters.ContainsKey($paramName)) {
                    $allParameters[$paramName] = $param
                }
            }
        }
    }
    
    Write-Host "  [INFO] Found $($allParameters.Count) unique parameters" -ForegroundColor Cyan
    
    # Generate all combinations (2^5 = 32 profiles per app type)
    $totalCombinations = [Math]::Pow(2, $stageOrder.Count)
    
    for ($i = 0; $i -lt $totalCombinations; $i++) {
        # Convert number to binary flags
        $binary = [Convert]::ToString($i, 2).PadLeft($stageOrder.Count, '0')
        
        # Create stage configuration
        $stageConfig = @{}
        $fileNameParts = @($appType)
        
        for ($j = 0; $j -lt $stageOrder.Count; $j++) {
            $stageName = $stageOrder[$j]
            $isEnabled = $binary[$j] -eq '1'
            $stageConfig[$stageName] = $isEnabled
            
            if ($isEnabled) {
                $fileNameParts += $stageName
            }
            else {
                $fileNameParts += "none"
            }
        }
        
        # Generate file name
        $fileName = ($fileNameParts -join "-") + ".yaml"
        $filePath = Join-Path $appProfilePath $fileName
        
        # Skip if exists and not forcing
        if ((Test-Path $filePath) -and -not $Force) {
            Write-Host "  [SKIP] $fileName (already exists)" -ForegroundColor DarkGray
            continue
        }
        
        # Generate profile content
        $profileContent = Generate-ProfileContent -AppType $appType -StageConfig $stageConfig -AllParameters $allParameters
        
        # Write to file
        Set-Content -Path $filePath -Value $profileContent -Encoding UTF8
        
        Write-Host "  [OK] $fileName" -ForegroundColor Green
        $totalGenerated++
        
        # Add to report
        $profileReport += [PSCustomObject]@{
            AppType = $appType
            Profile = $fileName
            Build = if ($stageConfig["build"]) { "✓" } else { "✗" }
            Linting = if ($stageConfig["linting"]) { "✓" } else { "✗" }
            UnitTests = if ($stageConfig["unit-tests"]) { "✓" } else { "✗" }
            SCA = if ($stageConfig["sca"]) { "✓" } else { "✗" }
            Publish = if ($stageConfig["publish"]) { "✓" } else { "✗" }
        }
    }
}

Write-Host ""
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
$readme += "## Profile Matrix"
$readme += ""
$readme += "| App Type | Profile | Build | Linting | Unit Tests | SCA | Publish |"
$readme += "|----------|---------|-------|---------|------------|-----|---------|"

foreach ($item in $profileReport) {
    $readme += "| $($item.AppType) | ``$($item.Profile)`` | $($item.Build) | $($item.Linting) | $($item.UnitTests) | $($item.SCA) | $($item.Publish) |"
}

$readme += ""
$readme += "## Usage Example"
$readme += ""
$readme += "```yaml"
$readme += "# azure-pipelines.yml"
$readme += "resources:"
$readme += "  repositories:"
$readme += "  - repository: templates"
$readme += "    type: git"
$readme += "    name: YourProject/pipeline-templates"
$readme += ""
$readme += "extends:"
$readme += "  template: profiles/react/react-linting-unit-tests-sca-publish.yaml@templates"
$readme += "  parameters:"
$readme += "    applicationFolder: 'src/MyApp'"
$readme += "    nodeVersion: '20.x'"
$readme += "```"
$readme += ""
$readme += "## Stage Naming Convention"
$readme += ""
$readme += "Profiles follow the pattern: ``<appType>-<build>-<linting>-<unit-tests>-<sca>-<publish>.yaml``"
$readme += ""
$readme += "- **build**: Always first, represents the build stage"
$readme += "- **linting**: Code quality and style checks"
$readme += "- **unit-tests**: Unit testing stage"
$readme += "- **sca**: Static code analysis (SonarQube, Trivy, etc.)"
$readme += "- **publish**: Publish to Azure Container Registry"
$readme += ""
$readme += "Use ``none`` for disabled stages."

Set-Content -Path $readmePath -Value ($readme -join "`n") -Encoding UTF8
Write-Host "[README] Generated at $readmePath" -ForegroundColor Cyan
Write-Host ""