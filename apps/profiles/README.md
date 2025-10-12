# Azure DevOps Pipeline Profiles - Quick Reference

**Generated**: 2025-10-12 17:42:35  
**Total Profiles**: **640**

---

## Profile Statistics

```
Total Profiles: 640

Per App Type:

  dotnet: 320 profiles
  react: 320 profiles


By Complexity:
  Basic (1-2 stages):     70 profiles
  Standard (3 stages):    106 profiles
  Advanced (4 stages):    158 profiles
  Complete (5 stages):    306 profiles
```

---

##  Quick Profile Selection

### By Development Stage

| Stage | Profile Pattern | Example |
|-------|----------------|---------|
| **PR Review** | `*-build-linting-none-none-none.yaml` | Fast code quality check# ==============================================================================
# FILE: scripts/generate-profiles.ps1 (COMPLETE AUTO-DISCOVERY)
# ==============================================================================
# Fully dynamic profile generator with automatic stage discovery
# ONLY HARDCODED: Stage execution order

param(
    [string]./apps/templates = "./apps/templates",
    [string]./apps/profiles = "./apps/profiles",
    [switch]False
)

Write-Host ""
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "Azure DevOps Profile Generator" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

if (-not (Test-Path ./apps/templates)) {
    Write-Error "Templates path not found: ./apps/templates"
    exit 1
}

# ============================================================================
# ONLY HARDCODED CONFIGURATION
# ============================================================================
build linting unit-tests sca publish = @("build", "linting", "unit-tests", "sca", "publish")

Write-Host "[CONFIG] Stage Order: build -> linting -> unit-tests -> sca -> publish" -ForegroundColor Cyan
Write-Host ""

# ============================================================================
# AUTOMATIC DISCOVERY OF FOLDER STRUCTURE
# ============================================================================

# Define special folders to exclude from app type discovery
shared none sca publish = @("shared", "none", "sca", "publish")

# Discover app types (any folder not in special folders)
dotnet react = Get-ChildItem -Path ./apps/templates -Directory | Where-Object {
    .Name -notin shared none sca publish
} | Select-Object -ExpandProperty Name

# Determine which stages are app-specific vs common based on folder existence
sca publish = @()
build linting unit-tests = @()

foreach (publish in build linting unit-tests sca publish) {
    .\apps\templates\publish = Join-Path ./apps/templates publish
    if (Test-Path .\apps\templates\publish) {
        # Stage folder exists at root = common stage
        sca publish += publish
    }
    else {
        # No stage folder at root = app-specific stage
        build linting unit-tests += publish
    }
}

Write-Host "[AUTO-DISCOVERED]" -ForegroundColor Green
Write-Host "  App Types: dotnet, react" -ForegroundColor Yellow
Write-Host "  App-Specific Stages: build, linting, unit-tests" -ForegroundColor Yellow
Write-Host "  Common Stages: sca, publish" -ForegroundColor Green
Write-Host "  Special Folders: shared, none, sca, publish" -ForegroundColor Magenta
Write-Host ""

# ============================================================================
# HELPER FUNCTIONS
# ============================================================================

function Get-TemplateParameters {
    param([string])
    
    if (-not (Test-Path )) { return @() }
    
    System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable = @()
     = Get-Content 
     = False
    
    foreach ( in ) {
         = .Trim()
        
        if ( -match "^parameters:\s*$") {
             = True
            continue
        }
        
        if ( -and  -match "^(stages:|jobs:|steps:)") {
            break
        }
        
        if ( -and  -match "^-\s*name:\s*(\w+)") {
             = [1]
            System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable += @{
                "name" = 
                "type" = "string"
                "default" = ""
            }
        }
        elseif ( -and  -match "^\s*type:\s*(\w+)" -and System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable.Count -gt 0) {
            System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable[-1]["type"] = [1]
        }
        elseif ( -and  -match "^\s*default:\s*[""']?([^""']*)[""']?" -and System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable.Count -gt 0) {
            System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable[-1]["default"] = [1]
        }
    }
    
    return System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable
}

function Get-AppTemplateStructure {
    param(
        [string]react,
        [string]./apps/templates,
        [array]build linting unit-tests,
        [array]sca publish
    )
    
     = @{}
     = Join-Path ./apps/templates react
     = Join-Path ./apps/templates "none"
    
    Write-Host "  Discovering templates for: react" -ForegroundColor Yellow
    
    foreach ( in build linting unit-tests sca publish) {
        [] = @{
            "variants" = @{}
            "isCommon" = False
        }
        
        if ( -in build linting unit-tests) {
            # App-specific stage: Look in app folder
            if (Test-Path ) {
                 = Get-ChildItem -Path  -Filter "-*.yaml"
                
                foreach ( in ) {
                    if (.BaseName -match "^-(.+)$") {
                         = [1]
                        
                        # Store the original variant name for template path
                        []["variants"][] = .FullName
                        
                        # Determine display name
                        if ( -eq react) {
                            Write-Host "    [APP-MAIN]  ->  (will use '' in profile name)" -ForegroundColor Green
                        }
                        elseif ( -eq ) {
                            Write-Host "    [APP-MAIN]  ->  (will use '' in profile name)" -ForegroundColor Green
                        }
                        else {
                            Write-Host "    [APP-TOOL]  -> " -ForegroundColor Cyan
                        }
                    }
                }
            }
            
            # Look for none template in common none/ folder
             = Join-Path  "-none.yaml"
            if (Test-Path ) {
                []["variants"]["none"] = 
                Write-Host "    [NONE]  -> none" -ForegroundColor Gray
            }
            else {
                Write-Host "    [WARN] Missing none/-none.yaml" -ForegroundColor Yellow
            }
        }
        elseif ( -in sca publish) {
            # Common stage: Look in stage folder at root
             = Join-Path ./apps/templates 
            []["isCommon"] = True
            
            if (Test-Path ) {
                 = Get-ChildItem -Path  -Filter "-*.yaml"
                
                foreach ( in ) {
                    if (.BaseName -match "^-(.+)$") {
                         = [1]
                        []["variants"][] = .FullName
                        
                        if ( -eq "none") {
                            Write-Host "    [NONE]  -> none" -ForegroundColor Gray
                        }
                        elseif ( -eq "all") {
                            Write-Host "    [COMMON-ALL]  -> all" -ForegroundColor Magenta
                        }
                        else {
                            Write-Host "    [COMMON-TOOL]  -> " -ForegroundColor Blue
                        }
                    }
                }
            }
        }
        
        # Validation: Ensure 'none' variant exists
        if (-not []["variants"].ContainsKey("none")) {
            Write-Host "    [ERROR] No 'none' template found for " -ForegroundColor Red
        }
    }
    
    return 
}

function Generate-ProfileContent {
    param(
        [string]react,
        [hashtable],
        [hashtable]System.Collections.Hashtable,
        [hashtable]System.Collections.Hashtable
    )
    
     = @()
    
    # Build description
     = @()
    foreach (publish in build linting unit-tests sca publish) {
        none = [publish]
        if (none -and none -ne "none") {
            if (none -eq react) {
                # Main app template (e.g., build-dotnet)
                 += publish
            }
            elseif (none -eq publish) {
                # Main stage template (e.g., linting-linting)
                 += publish
            }
            elseif (none -eq "all") {
                # All variants
                 += "publish(all)"
            }
            else {
                # Specific tool (e.g., stylecop, eslint)
                 += "publish(none)"
            }
        }
    }
     = if (.Count -gt 0) {  -join ", " } else { "none" }
    
     += "# Auto-generated profile for react"
     += "# Stages: "
     += "# Generated: 2025-10-12 17:42:35"
     += ""
    
    # Collect parameters
     = @{}
    
    foreach (publish in build linting unit-tests sca publish) {
        none = [publish]
        
        if (-not none -or none -eq "none") {
            continue
        }
        
        D:\a\1\s\apps\templates\publish\publish-build-image.yaml = System.Collections.Hashtable[publish]["variants"][none]
        
        if (D:\a\1\s\apps\templates\publish\publish-build-image.yaml) {
             = Get-TemplateParameters -FilePath D:\a\1\s\apps\templates\publish\publish-build-image.yaml
            
            foreach ( in ) {
                 = .name
                foreach ( in System.Collections.Hashtable.Keys) {
                    System.Collections.Hashtable = System.Collections.Hashtable[]
                    if (System.Collections.Hashtable.name -eq  -and System.Collections.Hashtable.stage -eq publish -and System.Collections.Hashtable.variant -eq none) {
                        if (-not .ContainsKey()) {
                            [] = System.Collections.Hashtable
                        }
                        break
                    }
                }
            }
        }
    }
    
    # Parameters section
     += "parameters:"
    if (.Count -gt 0) {
        foreach ( in (.Keys | Sort-Object)) {
             = []
             += "  - name: "
             += "    type: "
             = if (![string]::IsNullOrEmpty(.default)) { .default } else { "" }
             += "    default: ''"
        }
    }
    else {
         += "  # No parameters required for this profile"
    }
    
     += ""
     += "stages:"
    
    # Add stages
    foreach (publish in build linting unit-tests sca publish) {
        none = [publish]
        
        if (-not none -or none -eq "none") {
             = System.Collections.Hashtable[publish]["variants"]["none"]
            if () {
                #  =  -replace [regex]::Escape((Resolve-Path ".").Path), ""
                #  = .TrimStart('\', '/') -replace "\\", "/"
                #  = "../../" + 
                 = "../../../" 
                Write-Host "3" 

                 += "  - template: "
                Write-Host "3" 
                 += "    parameters: {}"
            }
        }
        else {
            D:\a\1\s\apps\templates\publish\publish-build-image.yaml = System.Collections.Hashtable[publish]["variants"][none]
            
            if (D:\a\1\s\apps\templates\publish\publish-build-image.yaml) {
                #  = D:\a\1\s\apps\templates\publish\publish-build-image.yaml -replace [regex]::Escape((Resolve-Path ".").Path), ""
                #  = .TrimStart('\', '/') -replace "\\", "/"
                #  = "../../" + 
                 = "../../../" 

                Write-Host "4" 
                 += "  - template: "
                Write-Host "4" 
                
                 = Get-TemplateParameters -FilePath D:\a\1\s\apps\templates\publish\publish-build-image.yaml
                
                if (.Count -gt 0) {
                     += "    parameters:"
                    foreach (System.Collections.Hashtable in ) {
                         += "      vmImage: ${{ parameters.vmImage }}"
                    }
                }
                else {
                     += "    parameters: {}"
                }
            }
        }
    }
    
    return ( -join "
")
}

# ============================================================================
# MAIN EXECUTION
# ============================================================================

if (-not (Test-Path ./apps/profiles)) {
    New-Item -ItemType Directory -Path ./apps/profiles -Force | Out-Null
}

if (dotnet react.Count -eq 0) {
    Write-Error "No app type directories found in ./apps/templates"
    exit 1
}

640 = 0

foreach (react in dotnet react) {
    Write-Host "=========================================" -ForegroundColor Cyan
    Write-Host "Processing: react" -ForegroundColor Cyan
    Write-Host "=========================================" -ForegroundColor Cyan
    
    # Discover template structure
    System.Collections.Hashtable = Get-AppTemplateStructure 
        -AppType react 
        -TemplatesPath ./apps/templates 
        -AppSpecificStages build linting unit-tests 
        -CommonStages sca publish
    
    # Collect parameters
    Write-Host ""
    Write-Host "  Collecting parameters..." -ForegroundColor Yellow
    System.Collections.Hashtable = @{}
    
    foreach (publish in build linting unit-tests sca publish) {
        foreach (none in System.Collections.Hashtable[publish]["variants"].Keys) {
            if (none -eq "none") { continue }
            
            D:\a\1\s\apps\templates\publish\publish-build-image.yaml = System.Collections.Hashtable[publish]["variants"][none]
            System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable = Get-TemplateParameters -FilePath D:\a\1\s\apps\templates\publish\publish-build-image.yaml
            
            foreach (System.Collections.Hashtable in System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable System.Collections.Hashtable) {
                publish-build-image-vmImage = "publish-none-vmImage"
                if (-not System.Collections.Hashtable.ContainsKey(publish-build-image-vmImage)) {
                    System.Collections.Hashtable[publish-build-image-vmImage] = @{
                        "name" = System.Collections.Hashtable.name
                        "type" = System.Collections.Hashtable.type
                        "default" = System.Collections.Hashtable.default
                        "stage" = publish
                        "variant" = none
                    }
                }
            }
        }
    }
    
    Write-Host "  Found 53 unique parameters" -ForegroundColor Green
    
    # Build variant options
    Write-Host ""
    Write-Host "  Building stage variant options..." -ForegroundColor Yellow
    
    System.Collections.Hashtable = @{}
    foreach (publish in build linting unit-tests sca publish) {
        none push-acr scan-image all build-image = @("none")
        
        foreach (none in System.Collections.Hashtable[publish]["variants"].Keys) {
            if (none -ne "none") {
                none push-acr scan-image all build-image += none
            }
        }
        
        System.Collections.Hashtable[publish] = none push-acr scan-image all build-image
        COMMON = if (System.Collections.Hashtable[publish]["isCommon"]) { "COMMON" } else { "APP" }
        Write-Host "    [COMMON] publish: none, push-acr, scan-image, all, build-image" -ForegroundColor Cyan
    }
    
    # Generate profiles
    Write-Host ""
    Write-Host "  Generating profiles..." -ForegroundColor Yellow
    
    .\apps\profiles\react = Join-Path ./apps/profiles react
    if (-not (Test-Path .\apps\profiles\react)) {
        New-Item -ItemType Directory -Path .\apps\profiles\react -Force | Out-Null
    }
    
    320 = 0
    
    function Generate-Combinations {
        param(
            [int],
            [hashtable]
        )
        
        if ( -ge build linting unit-tests sca publish.Count) {
            320++
            
            # Build filename with proper naming
             = @(react)
            foreach (publish in build linting unit-tests sca publish) {
                none = [publish]
                
                # Determine what to put in the filename
                if (none -eq "none") {
                    # Use "none" for skipped stages
                     += "none"
                }
                elseif (none -eq react) {
                    # If variant matches app type (e.g., build-dotnet), use stage name
                     += publish
                }
                elseif (none -eq publish) {
                    # If variant matches stage name (e.g., linting-linting), use stage name
                     += publish
                }
                elseif (none -eq "all") {
                    # Use "all" for all variants
                     += "all"
                }
                else {
                    # Use the tool name (e.g., stylecop, eslint, sonarqube)
                     += none
                }
            }
            
             = ( -join "-") + ".yaml"
             = Join-Path .\apps\profiles\react 
            
            if ((Test-Path ) -and -not False) {
                return
            }
            
             = Generate-ProfileContent 
                -AppType react 
                -StageSelection  
                -AllParameters System.Collections.Hashtable 
                -TemplateStructure System.Collections.Hashtable
            
             = New-Object System.Text.UTF8Encoding False
            [System.IO.File]::WriteAllText(, , )
            
            if (320 % 100 -eq 0) {
                Write-Host "    Generated 320 profiles..." -ForegroundColor Gray
            }
            
            return
        }
        
         = build linting unit-tests sca publish[]
        none push-acr scan-image all build-image = System.Collections.Hashtable[]
        
        foreach ( in none push-acr scan-image all build-image) {
             = .Clone()
            [] = 
            Generate-Combinations -StageIndex ( + 1) -CurrentSelection 
        }
    }
    
    Generate-Combinations -StageIndex 0 -CurrentSelection @{}
    
    Write-Host ""
    Write-Host "  [COMPLETE] Generated 320 profiles for react" -ForegroundColor Green
    640 += 320
    Write-Host ""
}

| **PR Review** | `*-build-linting-none-none-none.yaml` | Fast code quality check |
| **Feature Branch** | `*-build-linting-unit-tests-none-none.yaml` | Full validation |
| **Main/Develop** | `*-build-linting-unit-tests-sonarqube-none.yaml` | + Security analysis |
| **Production** | `*-build-linting-unit-tests-all-all.yaml` | Complete pipeline |

---

##  Profile Naming Convention

```
<apptype>-<build>-<linting>-<unit-tests>-<sca>-<publish>.yaml
```

**Available Options**:
- **build**: `build`, `none`
- **linting**: `linting`, tool name (`stylecop`, `eslint`, `checkstyle`), `none`
- **unit-tests**: `unit-tests`, `none`
- **sca**: `sonarqube`, `trivy`, `all`, `none`
- **publish**: `all`, `build-image`, `scan-image`, `push-acr`, `simple`, `none`

---

## ðŸš€ Quick Start Examples

### .NET Application

```yaml
# Basic: Build + Linting
extends:
  template: profiles/dotnet/dotnet-build-linting-none-none-none.yaml@templates
  parameters:
    applicationFolder: 'src/MyApp'
    dotnetVersion: '8.0.x'
```

```yaml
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
```

### React Application

```yaml
# Basic: Build + ESLint
extends:
  template: profiles/react/react-build-eslint-none-none-none.yaml@templates
  parameters:
    applicationFolder: 'src/my-react-app'
    nodeVersion: '20.x'
```

```yaml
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
```

### Java Application

```yaml
# Basic: Build + Checkstyle
extends:
  template: profiles/java/java-build-checkstyle-none-none-none.yaml@templates
  parameters:
    applicationFolder: 'src/my-java-app'
    javaVersion: '17'
```

```yaml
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
```

---

##  Common Required Parameters

### All Profiles
- `applicationFolder`: Path to your application code
- `vmImage`: Azure agent image (default: `ubuntu-latest`)

### .NET Profiles
- `dotnetVersion`: .NET SDK version (e.g., `8.0.x`)

### React Profiles
- `nodeVersion`: Node.js version (e.g., `20.x`)

### Java Profiles
- `javaVersion`: Java version (e.g., `17`)

### Profiles with SonarQube
- `sonarQubeProjectKey`: Your SonarQube project key
- `sonarQubeProjectName`: Your SonarQube project name
- `sonarQubeServiceConnection`: Service connection name (default: `SonarQube`)

### Profiles with Docker Publishing
- `imageName`: Docker image name
- `imageTag`: Docker image tag (default: `)
- `acrName`: Azure Container Registry name
- `acrServiceConnection`: ACR service connection name

### Profiles with Trivy Scanning
- `trivySeverity`: Severity levels (default: `HIGH,CRITICAL`)
- `trivyExitCode`: Exit code on vulnerabilities (default: `0`)
- `trivyIgnoreUnfixed`: Ignore unfixed vulnerabilities (default: `false`)

---

##  Optional Parameters

### Build Configuration
- `buildConfiguration`: Build configuration (default: `Release`)
- `treatWarningsAsErrors`: Fail on warnings (default: `false`)

### Linting Configuration
- `eslintMaxWarnings`: Max ESLint warnings (default: `0`)
- `formatVerifyOnly`: Only verify formatting (default: `true`)

### Docker Configuration
- `dockerfilePath`: Path to Dockerfile (default: `Dockerfile`)
- `buildArgs`: Docker build arguments
- `additionalTags`: Additional image tags (default: `latest`)

### Security Configuration
- `scanPath`: Path to scan (default: `.`)
- `trivyTimeout`: Trivy scan timeout (default: `10m`)

---

##  Browse All Profiles

To see all available profiles for your app type:

```bash
# List all .NET profiles
ls profiles/dotnet/

# List all React profiles
ls profiles/react/

# List all Java profiles
ls profiles/java/
```

---

##  Support

### Need a Custom Profile?
1. Check if templates exist for your requirements
2. Run: `.\scripts\generate-profiles.ps1 -Force`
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
- **Full README**: `README-FULL.md` (detailed parameter reference)
- **Template Documentation**: `../templates/README.md`
- **Generator Script**: `../scripts/generate-profiles.ps1`

---

**ðŸŽ‰ Ready to Go!**

1. Choose your profile from the list above
2. Copy the example
3. Update parameters for your application
4. Commit `azure-pipelines.yml`
5. Watch your pipeline run!

For questions or issues, contact your DevOps team.