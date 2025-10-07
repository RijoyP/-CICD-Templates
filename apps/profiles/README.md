# Azure DevOps Pipeline Profiles

**Generated:** 2025-10-07 12:17:36
**Total Profiles:** 160

## Profile Naming Convention

`apptype-build-linting-unit-tests-sca-publish.yaml`

### Stage Options

- **build**: `build` or `none`
- **linting**: `none` or `linting`
- **unit-tests**: `none` or `unit-tests`  
- **sca**: `none`, `sonarqube`, `trivy`, `dependency`, or `all`
- **publish**: `none` or `publish`

## Examples

| Profile | Description |
|---------|-------------|
| `dotnet-build-none-none-none-none.yaml` | Build only |
| `dotnet-build-linting-unit-tests-none-none.yaml` | Build + Linting + Tests |
| `dotnet-build-linting-unit-tests-sonarqube-publish.yaml` | Full pipeline with SonarQube |
| `dotnet-build-linting-unit-tests-trivy-publish.yaml` | Full pipeline with Trivy |
| `dotnet-build-linting-unit-tests-all-publish.yaml` | Full pipeline with ALL SCA tools |

## Usage

``yaml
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
``