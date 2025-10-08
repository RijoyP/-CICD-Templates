# Azure DevOps Pipeline Profiles

**Generated:** 2025-10-08 12:21:05
**Total Profiles:** 192

## Profile Naming Convention

`apptype-build-linting-unit-tests-sca-publish.yaml`

- Use stage name (e.g., `build`, `linting`) when stage is enabled with app-specific template
- Use `none` when stage is disabled
- Use variant name (e.g., `sonarqube`, `trivy`, `all`) for multi-job stages

## Examples

| Profile | Description |
|---------|-------------|
| `dotnet-build-none-none-none-none.yaml` | Build only |
| `dotnet-build-linting-none-none-none.yaml` | Build + Linting |
| `dotnet-build-linting-unit-tests-none-none.yaml` | Build + Linting + Tests |
| `dotnet-build-linting-unit-tests-sonarqube-none.yaml` | + SonarQube only |
| `dotnet-build-linting-unit-tests-trivy-none.yaml` | + Trivy only |
| `dotnet-build-linting-unit-tests-all-none.yaml` | + ALL SCA tools |
| `dotnet-build-linting-unit-tests-all-publish.yaml` | Full pipeline |

## SCA Variants Explained

### dotnet SCA Options

- **all**: Runs ALL SCA jobs in parallel (template: `sca-all.yaml`)
- **dependency**: Runs only dependency job (template: `sca-dependency.yaml`)
- **sonarqube**: Runs only sonarqube job (template: `sca-sonarqube.yaml`)
- **stage**: Runs only stage job (template: `sca-stage.yaml`)
- **trivy**: Runs only trivy job (template: `sca-trivy.yaml`)

### react SCA Options

- **all**: Runs ALL SCA jobs in parallel (template: `sca-all.yaml`)
- **dependency**: Runs only dependency job (template: `sca-dependency.yaml`)
- **sonarqube**: Runs only sonarqube job (template: `sca-sonarqube.yaml`)
- **stage**: Runs only stage job (template: `sca-stage.yaml`)
- **trivy**: Runs only trivy job (template: `sca-trivy.yaml`)

## Usage Examples

### Use Single SCA Tool
``yaml
extends:
  template: profiles/dotnet/dotnet-build-linting-unit-tests-sonarqube-none.yaml@templates
  parameters:
    sonarQubeProjectKey: 'my-project'
``

### Use All SCA Tools (Parallel Execution)
``yaml
extends:
  template: profiles/dotnet/dotnet-build-linting-unit-tests-all-publish.yaml@templates
  parameters:
    sonarQubeProjectKey: 'my-project'
    trivySeverity: 'HIGH,CRITICAL'
    dependencyCheckVersion: '8.4.0'
``

## Adding New Jobs

1. Create new template: `templates/sca-newjob.yaml`
2. Run: `.\scripts\generate-profiles.ps1 -Force`
3. New profiles automatically include new job as an option!

**No code changes needed!**