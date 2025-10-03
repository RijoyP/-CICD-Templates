# Azure DevOps Deployment Profiles

Auto-generated deployment profiles for different application types and stage combinations.

**Generated on:** 2025-10-03 14:57:03
**Total Profiles:** 0

## Available App Types

### stages

Total profiles: 0

## Profile Matrix

## Usage Examples

### Example 1: Using a Profile
`yaml
# azure-pipelines.yml
resources:
  repositories:
  - repository: templates
    type: git
    name: YourProject/pipeline-templates

extends:
  template: profiles/react/react-build-linting-unit-tests-publish.yaml@templates
  parameters:
    applicationFolder: 'src/MyApp'
    nodeVersion: '20.x'
`"
# Azure DevOps Deployment Profiles  Auto-generated deployment profiles for different application types and stage combinations.  **Generated on:** 2025-10-03 14:57:03 **Total Profiles:** 0  ## Available App Types  ### stages  Total profiles: 0  ## Profile Matrix  ## Usage Examples  ### Example 1: Using a Profile `yaml # azure-pipelines.yml resources:   repositories:   - repository: templates     type: git     name: YourProject/pipeline-templates  extends:   template: profiles/react/react-build-linting-unit-tests-publish.yaml@templates   parameters:     applicationFolder: 'src/MyApp'     nodeVersion: '20.x' += "
# Azure DevOps Deployment Profiles  Auto-generated deployment profiles for different application types and stage combinations.  **Generated on:** 2025-10-03 14:57:03 **Total Profiles:** 0  ## Available App Types  ### stages  Total profiles: 0  ## Profile Matrix  ## Usage Examples  ### Example 1: Using a Profile `yaml # azure-pipelines.yml resources:   repositories:   - repository: templates     type: git     name: YourProject/pipeline-templates  extends:   template: profiles/react/react-build-linting-unit-tests-publish.yaml@templates   parameters:     applicationFolder: 'src/MyApp'     nodeVersion: '20.x' += 
`yaml
extends:
  template: profiles/dotnet/dotnet-build-linting-unit-tests-sca-sonarqube-publish.yaml@templates
  parameters:
    applicationFolder: 'src/MyApp'
    dotnetVersion: '8.0.x'
    sonarQubeProjectKey: 'my-project-key'
    acrName: 'mycompanyacr'
`"
# Azure DevOps Deployment Profiles  Auto-generated deployment profiles for different application types and stage combinations.  **Generated on:** 2025-10-03 14:57:03 **Total Profiles:** 0  ## Available App Types  ### stages  Total profiles: 0  ## Profile Matrix  ## Usage Examples  ### Example 1: Using a Profile `yaml # azure-pipelines.yml resources:   repositories:   - repository: templates     type: git     name: YourProject/pipeline-templates  extends:   template: profiles/react/react-build-linting-unit-tests-publish.yaml@templates   parameters:     applicationFolder: 'src/MyApp'     nodeVersion: '20.x' `"
# Azure DevOps Deployment Profiles  Auto-generated deployment profiles for different application types and stage combinations.  **Generated on:** 2025-10-03 14:57:03 **Total Profiles:** 0  ## Available App Types  ### stages  Total profiles: 0  ## Profile Matrix  ## Usage Examples  ### Example 1: Using a Profile `yaml # azure-pipelines.yml resources:   repositories:   - repository: templates     type: git     name: YourProject/pipeline-templates  extends:   template: profiles/react/react-build-linting-unit-tests-publish.yaml@templates   parameters:     applicationFolder: 'src/MyApp'     nodeVersion: '20.x' += "
# Azure DevOps Deployment Profiles  Auto-generated deployment profiles for different application types and stage combinations.  **Generated on:** 2025-10-03 14:57:03 **Total Profiles:** 0  ## Available App Types  ### stages  Total profiles: 0  ## Profile Matrix  ## Usage Examples  ### Example 1: Using a Profile `yaml # azure-pipelines.yml resources:   repositories:   - repository: templates     type: git     name: YourProject/pipeline-templates  extends:   template: profiles/react/react-build-linting-unit-tests-publish.yaml@templates   parameters:     applicationFolder: 'src/MyApp'     nodeVersion: '20.x' +=  `yaml extends:   template: profiles/dotnet/dotnet-build-linting-unit-tests-sca-sonarqube-publish.yaml@templates   parameters:     applicationFolder: 'src/MyApp'     dotnetVersion: '8.0.x'     sonarQubeProjectKey: 'my-project-key'     acrName: 'mycompanyacr' += "
# Azure DevOps Deployment Profiles  Auto-generated deployment profiles for different application types and stage combinations.  **Generated on:** 2025-10-03 14:57:03 **Total Profiles:** 0  ## Available App Types  ### stages  Total profiles: 0  ## Profile Matrix  ## Usage Examples  ### Example 1: Using a Profile `yaml # azure-pipelines.yml resources:   repositories:   - repository: templates     type: git     name: YourProject/pipeline-templates  extends:   template: profiles/react/react-build-linting-unit-tests-publish.yaml@templates   parameters:     applicationFolder: 'src/MyApp'     nodeVersion: '20.x' `"
# Azure DevOps Deployment Profiles  Auto-generated deployment profiles for different application types and stage combinations.  **Generated on:** 2025-10-03 14:57:03 **Total Profiles:** 0  ## Available App Types  ### stages  Total profiles: 0  ## Profile Matrix  ## Usage Examples  ### Example 1: Using a Profile `yaml # azure-pipelines.yml resources:   repositories:   - repository: templates     type: git     name: YourProject/pipeline-templates  extends:   template: profiles/react/react-build-linting-unit-tests-publish.yaml@templates   parameters:     applicationFolder: 'src/MyApp'     nodeVersion: '20.x' += "
# Azure DevOps Deployment Profiles  Auto-generated deployment profiles for different application types and stage combinations.  **Generated on:** 2025-10-03 14:57:03 **Total Profiles:** 0  ## Available App Types  ### stages  Total profiles: 0  ## Profile Matrix  ## Usage Examples  ### Example 1: Using a Profile `yaml # azure-pipelines.yml resources:   repositories:   - repository: templates     type: git     name: YourProject/pipeline-templates  extends:   template: profiles/react/react-build-linting-unit-tests-publish.yaml@templates   parameters:     applicationFolder: 'src/MyApp'     nodeVersion: '20.x' +=  `yaml extends:   template: profiles/dotnet/dotnet-build-linting-unit-tests-sca-sonarqube-publish.yaml@templates   parameters:     applicationFolder: 'src/MyApp'     dotnetVersion: '8.0.x'     sonarQubeProjectKey: 'my-project-key'     acrName: 'mycompanyacr' += 

Profiles follow this pattern:
```
appType-stage1-stage2-...-stageN.yaml
```

Where each stage can be:
- The stage name (enabled)
- `none` (disabled)

## Adding New Stages

1. Create a new stage template in `templates/<apptype>/` or `templates/`
2. Follow the naming convention: `<stagename>-<apptype>.yaml` or `<stagename>-stage.yaml`
3. Run `generate-profiles.ps1` to regenerate all profiles

## Adding New App Types

1. Create a new directory under `templates/`
2. Add stage templates following the naming convention
3. Run `generate-profiles.ps1` to generate profiles