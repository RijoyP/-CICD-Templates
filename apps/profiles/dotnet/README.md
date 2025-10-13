# DOTNET Pipeline Profiles

**Total Profiles**: 320  
**Generated**: 2025-10-13 06:23:22

---

## Available Profiles


###  Basic (35 profiles)
> Fast CI - Build and basic checks

| Profile | Stages | Description |
|---------|--------|-------------|

| `dotnet-build-linting-none-none-none.yaml` | 2 | build:build, linting:linting |
| `dotnet-build-none-none-all-none.yaml` | 2 | build:build, sca:all |
| `dotnet-build-none-none-none-all.yaml` | 2 | build:build, publish:all |
| `dotnet-build-none-none-none-none.yaml` | 1 | build:build |
| `dotnet-build-none-none-sonarqube-none.yaml` | 2 | build:build, sca:sonarqube |
| `dotnet-build-none-none-trivy-none.yaml` | 2 | build:build, sca:trivy |
| `dotnet-build-roslyn-none-none-none.yaml` | 2 | build:build, linting:roslyn |
| `dotnet-build-stylecop-none-none-none.yaml` | 2 | build:build, linting:stylecop |
| `dotnet-none-linting-none-all-none.yaml` | 2 | linting:linting, sca:all |
| `dotnet-none-linting-none-none-all.yaml` | 2 | linting:linting, publish:all |
| `dotnet-none-linting-none-none-none.yaml` | 1 | linting:linting |
| `dotnet-none-linting-none-sonarqube-none.yaml` | 2 | linting:linting, sca:sonarqube |
| `dotnet-none-linting-none-trivy-none.yaml` | 2 | linting:linting, sca:trivy |
| `dotnet-none-none-none-all-all.yaml` | 2 | sca:all, publish:all |
| `dotnet-none-none-none-all-none.yaml` | 1 | sca:all |
| `dotnet-none-none-none-none-all.yaml` | 1 | publish:all |
| `dotnet-none-none-none-none-build-image.yaml` | 2 | publish:build, :image |
| `dotnet-none-none-none-none-none.yaml` | 0 | Minimal pipeline |
| `dotnet-none-none-none-none-push-acr.yaml` | 2 | publish:push, :acr |
| `dotnet-none-none-none-none-scan-image.yaml` | 2 | publish:scan, :image |
| `dotnet-none-none-none-sonarqube-all.yaml` | 2 | sca:sonarqube, publish:all |
| `dotnet-none-none-none-sonarqube-none.yaml` | 1 | sca:sonarqube |
| `dotnet-none-none-none-trivy-all.yaml` | 2 | sca:trivy, publish:all |
| `dotnet-none-none-none-trivy-none.yaml` | 1 | sca:trivy |
| `dotnet-none-none-unit-tests-none-none.yaml` | 2 | unit-tests:unit, sca:tests |
| `dotnet-none-roslyn-none-all-none.yaml` | 2 | linting:roslyn, sca:all |
| `dotnet-none-roslyn-none-none-all.yaml` | 2 | linting:roslyn, publish:all |
| `dotnet-none-roslyn-none-none-none.yaml` | 1 | linting:roslyn |
| `dotnet-none-roslyn-none-sonarqube-none.yaml` | 2 | linting:roslyn, sca:sonarqube |
| `dotnet-none-roslyn-none-trivy-none.yaml` | 2 | linting:roslyn, sca:trivy |
| `dotnet-none-stylecop-none-all-none.yaml` | 2 | linting:stylecop, sca:all |
| `dotnet-none-stylecop-none-none-all.yaml` | 2 | linting:stylecop, publish:all |
| `dotnet-none-stylecop-none-none-none.yaml` | 1 | linting:stylecop |
| `dotnet-none-stylecop-none-sonarqube-none.yaml` | 2 | linting:stylecop, sca:sonarqube |
| `dotnet-none-stylecop-none-trivy-none.yaml` | 2 | linting:stylecop, sca:trivy |

###  Standard (53 profiles)
> Development - Build, Linting, Tests

| Profile | Stages | Description |
|---------|--------|-------------|

| `dotnet-build-linting-none-all-none.yaml` | 3 | build:build, linting:linting, sca:all |
| `dotnet-build-linting-none-none-all.yaml` | 3 | build:build, linting:linting, publish:all |
| `dotnet-build-linting-none-sonarqube-none.yaml` | 3 | build:build, linting:linting, sca:sonarqube |
| `dotnet-build-linting-none-trivy-none.yaml` | 3 | build:build, linting:linting, sca:trivy |
| `dotnet-build-none-none-all-all.yaml` | 3 | build:build, sca:all, publish:all |
| `dotnet-build-none-none-none-build-image.yaml` | 3 | build:build, publish:build, :image |
| `dotnet-build-none-none-none-push-acr.yaml` | 3 | build:build, publish:push, :acr |
| `dotnet-build-none-none-none-scan-image.yaml` | 3 | build:build, publish:scan, :image |
| `dotnet-build-none-none-sonarqube-all.yaml` | 3 | build:build, sca:sonarqube, publish:all |
| `dotnet-build-none-none-trivy-all.yaml` | 3 | build:build, sca:trivy, publish:all |
| `dotnet-build-none-unit-tests-none-none.yaml` | 3 | build:build, unit-tests:unit, sca:tests |
| `dotnet-build-roslyn-none-all-none.yaml` | 3 | build:build, linting:roslyn, sca:all |
| `dotnet-build-roslyn-none-none-all.yaml` | 3 | build:build, linting:roslyn, publish:all |
| `dotnet-build-roslyn-none-sonarqube-none.yaml` | 3 | build:build, linting:roslyn, sca:sonarqube |
| `dotnet-build-roslyn-none-trivy-none.yaml` | 3 | build:build, linting:roslyn, sca:trivy |
| `dotnet-build-stylecop-none-all-none.yaml` | 3 | build:build, linting:stylecop, sca:all |
| `dotnet-build-stylecop-none-none-all.yaml` | 3 | build:build, linting:stylecop, publish:all |
| `dotnet-build-stylecop-none-sonarqube-none.yaml` | 3 | build:build, linting:stylecop, sca:sonarqube |
| `dotnet-build-stylecop-none-trivy-none.yaml` | 3 | build:build, linting:stylecop, sca:trivy |
| `dotnet-none-linting-none-all-all.yaml` | 3 | linting:linting, sca:all, publish:all |
| `dotnet-none-linting-none-none-build-image.yaml` | 3 | linting:linting, publish:build, :image |
| `dotnet-none-linting-none-none-push-acr.yaml` | 3 | linting:linting, publish:push, :acr |
| `dotnet-none-linting-none-none-scan-image.yaml` | 3 | linting:linting, publish:scan, :image |
| `dotnet-none-linting-none-sonarqube-all.yaml` | 3 | linting:linting, sca:sonarqube, publish:all |
| `dotnet-none-linting-none-trivy-all.yaml` | 3 | linting:linting, sca:trivy, publish:all |
| `dotnet-none-linting-unit-tests-none-none.yaml` | 3 | linting:linting, unit-tests:unit, sca:tests |
| `dotnet-none-none-none-all-build-image.yaml` | 3 | sca:all, publish:build, :image |
| `dotnet-none-none-none-all-push-acr.yaml` | 3 | sca:all, publish:push, :acr |
| `dotnet-none-none-none-all-scan-image.yaml` | 3 | sca:all, publish:scan, :image |
| `dotnet-none-none-none-sonarqube-build-image.yaml` | 3 | sca:sonarqube, publish:build, :image |
| `dotnet-none-none-none-sonarqube-push-acr.yaml` | 3 | sca:sonarqube, publish:push, :acr |
| `dotnet-none-none-none-sonarqube-scan-image.yaml` | 3 | sca:sonarqube, publish:scan, :image |
| `dotnet-none-none-none-trivy-build-image.yaml` | 3 | sca:trivy, publish:build, :image |
| `dotnet-none-none-none-trivy-push-acr.yaml` | 3 | sca:trivy, publish:push, :acr |
| `dotnet-none-none-none-trivy-scan-image.yaml` | 3 | sca:trivy, publish:scan, :image |
| `dotnet-none-none-unit-tests-all-none.yaml` | 3 | unit-tests:unit, sca:tests, publish:all |
| `dotnet-none-none-unit-tests-none-all.yaml` | 3 | unit-tests:unit, sca:tests, :all |
| `dotnet-none-none-unit-tests-sonarqube-none.yaml` | 3 | unit-tests:unit, sca:tests, publish:sonarqube |
| `dotnet-none-none-unit-tests-trivy-none.yaml` | 3 | unit-tests:unit, sca:tests, publish:trivy |
| `dotnet-none-roslyn-none-all-all.yaml` | 3 | linting:roslyn, sca:all, publish:all |
| `dotnet-none-roslyn-none-none-build-image.yaml` | 3 | linting:roslyn, publish:build, :image |
| `dotnet-none-roslyn-none-none-push-acr.yaml` | 3 | linting:roslyn, publish:push, :acr |
| `dotnet-none-roslyn-none-none-scan-image.yaml` | 3 | linting:roslyn, publish:scan, :image |
| `dotnet-none-roslyn-none-sonarqube-all.yaml` | 3 | linting:roslyn, sca:sonarqube, publish:all |
| `dotnet-none-roslyn-none-trivy-all.yaml` | 3 | linting:roslyn, sca:trivy, publish:all |
| `dotnet-none-roslyn-unit-tests-none-none.yaml` | 3 | linting:roslyn, unit-tests:unit, sca:tests |
| `dotnet-none-stylecop-none-all-all.yaml` | 3 | linting:stylecop, sca:all, publish:all |
| `dotnet-none-stylecop-none-none-build-image.yaml` | 3 | linting:stylecop, publish:build, :image |
| `dotnet-none-stylecop-none-none-push-acr.yaml` | 3 | linting:stylecop, publish:push, :acr |
| `dotnet-none-stylecop-none-none-scan-image.yaml` | 3 | linting:stylecop, publish:scan, :image |
| `dotnet-none-stylecop-none-sonarqube-all.yaml` | 3 | linting:stylecop, sca:sonarqube, publish:all |
| `dotnet-none-stylecop-none-trivy-all.yaml` | 3 | linting:stylecop, sca:trivy, publish:all |
| `dotnet-none-stylecop-unit-tests-none-none.yaml` | 3 | linting:stylecop, unit-tests:unit, sca:tests |

###  Advanced (79 profiles)
> Security - Adds SCA scanning

| Profile | Stages | Description |
|---------|--------|-------------|

| `dotnet-build-linting-none-all-all.yaml` | 4 | build:build, linting:linting, sca:all, publish:all |
| `dotnet-build-linting-none-none-build-image.yaml` | 4 | build:build, linting:linting, publish:build, :image |
| `dotnet-build-linting-none-none-push-acr.yaml` | 4 | build:build, linting:linting, publish:push, :acr |
| `dotnet-build-linting-none-none-scan-image.yaml` | 4 | build:build, linting:linting, publish:scan, :image |
| `dotnet-build-linting-none-sonarqube-all.yaml` | 4 | build:build, linting:linting, sca:sonarqube, publish:all |
| `dotnet-build-linting-none-trivy-all.yaml` | 4 | build:build, linting:linting, sca:trivy, publish:all |
| `dotnet-build-linting-unit-tests-none-none.yaml` | 4 | build:build, linting:linting, unit-tests:unit, sca:tests |
| `dotnet-build-none-none-all-build-image.yaml` | 4 | build:build, sca:all, publish:build, :image |
| `dotnet-build-none-none-all-push-acr.yaml` | 4 | build:build, sca:all, publish:push, :acr |
| `dotnet-build-none-none-all-scan-image.yaml` | 4 | build:build, sca:all, publish:scan, :image |
| `dotnet-build-none-none-sonarqube-build-image.yaml` | 4 | build:build, sca:sonarqube, publish:build, :image |
| `dotnet-build-none-none-sonarqube-push-acr.yaml` | 4 | build:build, sca:sonarqube, publish:push, :acr |
| `dotnet-build-none-none-sonarqube-scan-image.yaml` | 4 | build:build, sca:sonarqube, publish:scan, :image |
| `dotnet-build-none-none-trivy-build-image.yaml` | 4 | build:build, sca:trivy, publish:build, :image |
| `dotnet-build-none-none-trivy-push-acr.yaml` | 4 | build:build, sca:trivy, publish:push, :acr |
| `dotnet-build-none-none-trivy-scan-image.yaml` | 4 | build:build, sca:trivy, publish:scan, :image |
| `dotnet-build-none-unit-tests-all-none.yaml` | 4 | build:build, unit-tests:unit, sca:tests, publish:all |
| `dotnet-build-none-unit-tests-none-all.yaml` | 4 | build:build, unit-tests:unit, sca:tests, :all |
| `dotnet-build-none-unit-tests-sonarqube-none.yaml` | 4 | build:build, unit-tests:unit, sca:tests, publish:sonarqube |
| `dotnet-build-none-unit-tests-trivy-none.yaml` | 4 | build:build, unit-tests:unit, sca:tests, publish:trivy |
| `dotnet-build-roslyn-none-all-all.yaml` | 4 | build:build, linting:roslyn, sca:all, publish:all |
| `dotnet-build-roslyn-none-none-build-image.yaml` | 4 | build:build, linting:roslyn, publish:build, :image |
| `dotnet-build-roslyn-none-none-push-acr.yaml` | 4 | build:build, linting:roslyn, publish:push, :acr |
| `dotnet-build-roslyn-none-none-scan-image.yaml` | 4 | build:build, linting:roslyn, publish:scan, :image |
| `dotnet-build-roslyn-none-sonarqube-all.yaml` | 4 | build:build, linting:roslyn, sca:sonarqube, publish:all |
| `dotnet-build-roslyn-none-trivy-all.yaml` | 4 | build:build, linting:roslyn, sca:trivy, publish:all |
| `dotnet-build-roslyn-unit-tests-none-none.yaml` | 4 | build:build, linting:roslyn, unit-tests:unit, sca:tests |
| `dotnet-build-stylecop-none-all-all.yaml` | 4 | build:build, linting:stylecop, sca:all, publish:all |
| `dotnet-build-stylecop-none-none-build-image.yaml` | 4 | build:build, linting:stylecop, publish:build, :image |
| `dotnet-build-stylecop-none-none-push-acr.yaml` | 4 | build:build, linting:stylecop, publish:push, :acr |
| `dotnet-build-stylecop-none-none-scan-image.yaml` | 4 | build:build, linting:stylecop, publish:scan, :image |
| `dotnet-build-stylecop-none-sonarqube-all.yaml` | 4 | build:build, linting:stylecop, sca:sonarqube, publish:all |
| `dotnet-build-stylecop-none-trivy-all.yaml` | 4 | build:build, linting:stylecop, sca:trivy, publish:all |
| `dotnet-build-stylecop-unit-tests-none-none.yaml` | 4 | build:build, linting:stylecop, unit-tests:unit, sca:tests |
| `dotnet-none-linting-none-all-build-image.yaml` | 4 | linting:linting, sca:all, publish:build, :image |
| `dotnet-none-linting-none-all-push-acr.yaml` | 4 | linting:linting, sca:all, publish:push, :acr |
| `dotnet-none-linting-none-all-scan-image.yaml` | 4 | linting:linting, sca:all, publish:scan, :image |
| `dotnet-none-linting-none-sonarqube-build-image.yaml` | 4 | linting:linting, sca:sonarqube, publish:build, :image |
| `dotnet-none-linting-none-sonarqube-push-acr.yaml` | 4 | linting:linting, sca:sonarqube, publish:push, :acr |
| `dotnet-none-linting-none-sonarqube-scan-image.yaml` | 4 | linting:linting, sca:sonarqube, publish:scan, :image |
| `dotnet-none-linting-none-trivy-build-image.yaml` | 4 | linting:linting, sca:trivy, publish:build, :image |
| `dotnet-none-linting-none-trivy-push-acr.yaml` | 4 | linting:linting, sca:trivy, publish:push, :acr |
| `dotnet-none-linting-none-trivy-scan-image.yaml` | 4 | linting:linting, sca:trivy, publish:scan, :image |
| `dotnet-none-linting-unit-tests-all-none.yaml` | 4 | linting:linting, unit-tests:unit, sca:tests, publish:all |
| `dotnet-none-linting-unit-tests-none-all.yaml` | 4 | linting:linting, unit-tests:unit, sca:tests, :all |
| `dotnet-none-linting-unit-tests-sonarqube-none.yaml` | 4 | linting:linting, unit-tests:unit, sca:tests, publish:sonarqube |
| `dotnet-none-linting-unit-tests-trivy-none.yaml` | 4 | linting:linting, unit-tests:unit, sca:tests, publish:trivy |
| `dotnet-none-none-unit-tests-all-all.yaml` | 4 | unit-tests:unit, sca:tests, publish:all, :all |
| `dotnet-none-none-unit-tests-none-build-image.yaml` | 4 | unit-tests:unit, sca:tests, :build, :image |
| `dotnet-none-none-unit-tests-none-push-acr.yaml` | 4 | unit-tests:unit, sca:tests, :push, :acr |
| `dotnet-none-none-unit-tests-none-scan-image.yaml` | 4 | unit-tests:unit, sca:tests, :scan, :image |
| `dotnet-none-none-unit-tests-sonarqube-all.yaml` | 4 | unit-tests:unit, sca:tests, publish:sonarqube, :all |
| `dotnet-none-none-unit-tests-trivy-all.yaml` | 4 | unit-tests:unit, sca:tests, publish:trivy, :all |
| `dotnet-none-roslyn-none-all-build-image.yaml` | 4 | linting:roslyn, sca:all, publish:build, :image |
| `dotnet-none-roslyn-none-all-push-acr.yaml` | 4 | linting:roslyn, sca:all, publish:push, :acr |
| `dotnet-none-roslyn-none-all-scan-image.yaml` | 4 | linting:roslyn, sca:all, publish:scan, :image |
| `dotnet-none-roslyn-none-sonarqube-build-image.yaml` | 4 | linting:roslyn, sca:sonarqube, publish:build, :image |
| `dotnet-none-roslyn-none-sonarqube-push-acr.yaml` | 4 | linting:roslyn, sca:sonarqube, publish:push, :acr |
| `dotnet-none-roslyn-none-sonarqube-scan-image.yaml` | 4 | linting:roslyn, sca:sonarqube, publish:scan, :image |
| `dotnet-none-roslyn-none-trivy-build-image.yaml` | 4 | linting:roslyn, sca:trivy, publish:build, :image |
| `dotnet-none-roslyn-none-trivy-push-acr.yaml` | 4 | linting:roslyn, sca:trivy, publish:push, :acr |
| `dotnet-none-roslyn-none-trivy-scan-image.yaml` | 4 | linting:roslyn, sca:trivy, publish:scan, :image |
| `dotnet-none-roslyn-unit-tests-all-none.yaml` | 4 | linting:roslyn, unit-tests:unit, sca:tests, publish:all |
| `dotnet-none-roslyn-unit-tests-none-all.yaml` | 4 | linting:roslyn, unit-tests:unit, sca:tests, :all |
| `dotnet-none-roslyn-unit-tests-sonarqube-none.yaml` | 4 | linting:roslyn, unit-tests:unit, sca:tests, publish:sonarqube |
| `dotnet-none-roslyn-unit-tests-trivy-none.yaml` | 4 | linting:roslyn, unit-tests:unit, sca:tests, publish:trivy |
| `dotnet-none-stylecop-none-all-build-image.yaml` | 4 | linting:stylecop, sca:all, publish:build, :image |
| `dotnet-none-stylecop-none-all-push-acr.yaml` | 4 | linting:stylecop, sca:all, publish:push, :acr |
| `dotnet-none-stylecop-none-all-scan-image.yaml` | 4 | linting:stylecop, sca:all, publish:scan, :image |
| `dotnet-none-stylecop-none-sonarqube-build-image.yaml` | 4 | linting:stylecop, sca:sonarqube, publish:build, :image |
| `dotnet-none-stylecop-none-sonarqube-push-acr.yaml` | 4 | linting:stylecop, sca:sonarqube, publish:push, :acr |
| `dotnet-none-stylecop-none-sonarqube-scan-image.yaml` | 4 | linting:stylecop, sca:sonarqube, publish:scan, :image |
| `dotnet-none-stylecop-none-trivy-build-image.yaml` | 4 | linting:stylecop, sca:trivy, publish:build, :image |
| `dotnet-none-stylecop-none-trivy-push-acr.yaml` | 4 | linting:stylecop, sca:trivy, publish:push, :acr |
| `dotnet-none-stylecop-none-trivy-scan-image.yaml` | 4 | linting:stylecop, sca:trivy, publish:scan, :image |
| `dotnet-none-stylecop-unit-tests-all-none.yaml` | 4 | linting:stylecop, unit-tests:unit, sca:tests, publish:all |
| `dotnet-none-stylecop-unit-tests-none-all.yaml` | 4 | linting:stylecop, unit-tests:unit, sca:tests, :all |
| `dotnet-none-stylecop-unit-tests-sonarqube-none.yaml` | 4 | linting:stylecop, unit-tests:unit, sca:tests, publish:sonarqube |
| `dotnet-none-stylecop-unit-tests-trivy-none.yaml` | 4 | linting:stylecop, unit-tests:unit, sca:tests, publish:trivy |

###  Complete (153 profiles)
> Production - Full pipeline with Docker

| Profile | Stages | Description |
|---------|--------|-------------|

| `dotnet-build-linting-none-all-build-image.yaml` | 5 | build:build, linting:linting, sca:all, publish:build, :image |
| `dotnet-build-linting-none-all-push-acr.yaml` | 5 | build:build, linting:linting, sca:all, publish:push, :acr |
| `dotnet-build-linting-none-all-scan-image.yaml` | 5 | build:build, linting:linting, sca:all, publish:scan, :image |
| `dotnet-build-linting-none-sonarqube-build-image.yaml` | 5 | build:build, linting:linting, sca:sonarqube, publish:build, :image |
| `dotnet-build-linting-none-sonarqube-push-acr.yaml` | 5 | build:build, linting:linting, sca:sonarqube, publish:push, :acr |
| `dotnet-build-linting-none-sonarqube-scan-image.yaml` | 5 | build:build, linting:linting, sca:sonarqube, publish:scan, :image |
| `dotnet-build-linting-none-trivy-build-image.yaml` | 5 | build:build, linting:linting, sca:trivy, publish:build, :image |
| `dotnet-build-linting-none-trivy-push-acr.yaml` | 5 | build:build, linting:linting, sca:trivy, publish:push, :acr |
| `dotnet-build-linting-none-trivy-scan-image.yaml` | 5 | build:build, linting:linting, sca:trivy, publish:scan, :image |
| `dotnet-build-linting-unit-tests-all-all.yaml` | 6 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:all, :all |
| `dotnet-build-linting-unit-tests-all-build-image.yaml` | 7 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:all, :build, :image |
| `dotnet-build-linting-unit-tests-all-none.yaml` | 5 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:all |
| `dotnet-build-linting-unit-tests-all-push-acr.yaml` | 7 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:all, :push, :acr |
| `dotnet-build-linting-unit-tests-all-scan-image.yaml` | 7 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:all, :scan, :image |
| `dotnet-build-linting-unit-tests-none-all.yaml` | 5 | build:build, linting:linting, unit-tests:unit, sca:tests, :all |
| `dotnet-build-linting-unit-tests-none-build-image.yaml` | 6 | build:build, linting:linting, unit-tests:unit, sca:tests, :build, :image |
| `dotnet-build-linting-unit-tests-none-push-acr.yaml` | 6 | build:build, linting:linting, unit-tests:unit, sca:tests, :push, :acr |
| `dotnet-build-linting-unit-tests-none-scan-image.yaml` | 6 | build:build, linting:linting, unit-tests:unit, sca:tests, :scan, :image |
| `dotnet-build-linting-unit-tests-sonarqube-all.yaml` | 6 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:sonarqube, :all |
| `dotnet-build-linting-unit-tests-sonarqube-build-image.yaml` | 7 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:sonarqube, :build, :image |
| `dotnet-build-linting-unit-tests-sonarqube-none.yaml` | 5 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:sonarqube |
| `dotnet-build-linting-unit-tests-sonarqube-push-acr.yaml` | 7 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:sonarqube, :push, :acr |
| `dotnet-build-linting-unit-tests-sonarqube-scan-image.yaml` | 7 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:sonarqube, :scan, :image |
| `dotnet-build-linting-unit-tests-trivy-all.yaml` | 6 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:trivy, :all |
| `dotnet-build-linting-unit-tests-trivy-build-image.yaml` | 7 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:trivy, :build, :image |
| `dotnet-build-linting-unit-tests-trivy-none.yaml` | 5 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:trivy |
| `dotnet-build-linting-unit-tests-trivy-push-acr.yaml` | 7 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:trivy, :push, :acr |
| `dotnet-build-linting-unit-tests-trivy-scan-image.yaml` | 7 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:trivy, :scan, :image |
| `dotnet-build-none-unit-tests-all-all.yaml` | 5 | build:build, unit-tests:unit, sca:tests, publish:all, :all |
| `dotnet-build-none-unit-tests-all-build-image.yaml` | 6 | build:build, unit-tests:unit, sca:tests, publish:all, :build, :image |
| `dotnet-build-none-unit-tests-all-push-acr.yaml` | 6 | build:build, unit-tests:unit, sca:tests, publish:all, :push, :acr |
| `dotnet-build-none-unit-tests-all-scan-image.yaml` | 6 | build:build, unit-tests:unit, sca:tests, publish:all, :scan, :image |
| `dotnet-build-none-unit-tests-none-build-image.yaml` | 5 | build:build, unit-tests:unit, sca:tests, :build, :image |
| `dotnet-build-none-unit-tests-none-push-acr.yaml` | 5 | build:build, unit-tests:unit, sca:tests, :push, :acr |
| `dotnet-build-none-unit-tests-none-scan-image.yaml` | 5 | build:build, unit-tests:unit, sca:tests, :scan, :image |
| `dotnet-build-none-unit-tests-sonarqube-all.yaml` | 5 | build:build, unit-tests:unit, sca:tests, publish:sonarqube, :all |
| `dotnet-build-none-unit-tests-sonarqube-build-image.yaml` | 6 | build:build, unit-tests:unit, sca:tests, publish:sonarqube, :build, :image |
| `dotnet-build-none-unit-tests-sonarqube-push-acr.yaml` | 6 | build:build, unit-tests:unit, sca:tests, publish:sonarqube, :push, :acr |
| `dotnet-build-none-unit-tests-sonarqube-scan-image.yaml` | 6 | build:build, unit-tests:unit, sca:tests, publish:sonarqube, :scan, :image |
| `dotnet-build-none-unit-tests-trivy-all.yaml` | 5 | build:build, unit-tests:unit, sca:tests, publish:trivy, :all |
| `dotnet-build-none-unit-tests-trivy-build-image.yaml` | 6 | build:build, unit-tests:unit, sca:tests, publish:trivy, :build, :image |
| `dotnet-build-none-unit-tests-trivy-push-acr.yaml` | 6 | build:build, unit-tests:unit, sca:tests, publish:trivy, :push, :acr |
| `dotnet-build-none-unit-tests-trivy-scan-image.yaml` | 6 | build:build, unit-tests:unit, sca:tests, publish:trivy, :scan, :image |
| `dotnet-build-roslyn-none-all-build-image.yaml` | 5 | build:build, linting:roslyn, sca:all, publish:build, :image |
| `dotnet-build-roslyn-none-all-push-acr.yaml` | 5 | build:build, linting:roslyn, sca:all, publish:push, :acr |
| `dotnet-build-roslyn-none-all-scan-image.yaml` | 5 | build:build, linting:roslyn, sca:all, publish:scan, :image |
| `dotnet-build-roslyn-none-sonarqube-build-image.yaml` | 5 | build:build, linting:roslyn, sca:sonarqube, publish:build, :image |
| `dotnet-build-roslyn-none-sonarqube-push-acr.yaml` | 5 | build:build, linting:roslyn, sca:sonarqube, publish:push, :acr |
| `dotnet-build-roslyn-none-sonarqube-scan-image.yaml` | 5 | build:build, linting:roslyn, sca:sonarqube, publish:scan, :image |
| `dotnet-build-roslyn-none-trivy-build-image.yaml` | 5 | build:build, linting:roslyn, sca:trivy, publish:build, :image |
| `dotnet-build-roslyn-none-trivy-push-acr.yaml` | 5 | build:build, linting:roslyn, sca:trivy, publish:push, :acr |
| `dotnet-build-roslyn-none-trivy-scan-image.yaml` | 5 | build:build, linting:roslyn, sca:trivy, publish:scan, :image |
| `dotnet-build-roslyn-unit-tests-all-all.yaml` | 6 | build:build, linting:roslyn, unit-tests:unit, sca:tests, publish:all, :all |
| `dotnet-build-roslyn-unit-tests-all-build-image.yaml` | 7 | build:build, linting:roslyn, unit-tests:unit, sca:tests, publish:all, :build, :image |
| `dotnet-build-roslyn-unit-tests-all-none.yaml` | 5 | build:build, linting:roslyn, unit-tests:unit, sca:tests, publish:all |
| `dotnet-build-roslyn-unit-tests-all-push-acr.yaml` | 7 | build:build, linting:roslyn, unit-tests:unit, sca:tests, publish:all, :push, :acr |
| `dotnet-build-roslyn-unit-tests-all-scan-image.yaml` | 7 | build:build, linting:roslyn, unit-tests:unit, sca:tests, publish:all, :scan, :image |
| `dotnet-build-roslyn-unit-tests-none-all.yaml` | 5 | build:build, linting:roslyn, unit-tests:unit, sca:tests, :all |
| `dotnet-build-roslyn-unit-tests-none-build-image.yaml` | 6 | build:build, linting:roslyn, unit-tests:unit, sca:tests, :build, :image |
| `dotnet-build-roslyn-unit-tests-none-push-acr.yaml` | 6 | build:build, linting:roslyn, unit-tests:unit, sca:tests, :push, :acr |
| `dotnet-build-roslyn-unit-tests-none-scan-image.yaml` | 6 | build:build, linting:roslyn, unit-tests:unit, sca:tests, :scan, :image |
| `dotnet-build-roslyn-unit-tests-sonarqube-all.yaml` | 6 | build:build, linting:roslyn, unit-tests:unit, sca:tests, publish:sonarqube, :all |
| `dotnet-build-roslyn-unit-tests-sonarqube-build-image.yaml` | 7 | build:build, linting:roslyn, unit-tests:unit, sca:tests, publish:sonarqube, :build, :image |
| `dotnet-build-roslyn-unit-tests-sonarqube-none.yaml` | 5 | build:build, linting:roslyn, unit-tests:unit, sca:tests, publish:sonarqube |
| `dotnet-build-roslyn-unit-tests-sonarqube-push-acr.yaml` | 7 | build:build, linting:roslyn, unit-tests:unit, sca:tests, publish:sonarqube, :push, :acr |
| `dotnet-build-roslyn-unit-tests-sonarqube-scan-image.yaml` | 7 | build:build, linting:roslyn, unit-tests:unit, sca:tests, publish:sonarqube, :scan, :image |
| `dotnet-build-roslyn-unit-tests-trivy-all.yaml` | 6 | build:build, linting:roslyn, unit-tests:unit, sca:tests, publish:trivy, :all |
| `dotnet-build-roslyn-unit-tests-trivy-build-image.yaml` | 7 | build:build, linting:roslyn, unit-tests:unit, sca:tests, publish:trivy, :build, :image |
| `dotnet-build-roslyn-unit-tests-trivy-none.yaml` | 5 | build:build, linting:roslyn, unit-tests:unit, sca:tests, publish:trivy |
| `dotnet-build-roslyn-unit-tests-trivy-push-acr.yaml` | 7 | build:build, linting:roslyn, unit-tests:unit, sca:tests, publish:trivy, :push, :acr |
| `dotnet-build-roslyn-unit-tests-trivy-scan-image.yaml` | 7 | build:build, linting:roslyn, unit-tests:unit, sca:tests, publish:trivy, :scan, :image |
| `dotnet-build-stylecop-none-all-build-image.yaml` | 5 | build:build, linting:stylecop, sca:all, publish:build, :image |
| `dotnet-build-stylecop-none-all-push-acr.yaml` | 5 | build:build, linting:stylecop, sca:all, publish:push, :acr |
| `dotnet-build-stylecop-none-all-scan-image.yaml` | 5 | build:build, linting:stylecop, sca:all, publish:scan, :image |
| `dotnet-build-stylecop-none-sonarqube-build-image.yaml` | 5 | build:build, linting:stylecop, sca:sonarqube, publish:build, :image |
| `dotnet-build-stylecop-none-sonarqube-push-acr.yaml` | 5 | build:build, linting:stylecop, sca:sonarqube, publish:push, :acr |
| `dotnet-build-stylecop-none-sonarqube-scan-image.yaml` | 5 | build:build, linting:stylecop, sca:sonarqube, publish:scan, :image |
| `dotnet-build-stylecop-none-trivy-build-image.yaml` | 5 | build:build, linting:stylecop, sca:trivy, publish:build, :image |
| `dotnet-build-stylecop-none-trivy-push-acr.yaml` | 5 | build:build, linting:stylecop, sca:trivy, publish:push, :acr |
| `dotnet-build-stylecop-none-trivy-scan-image.yaml` | 5 | build:build, linting:stylecop, sca:trivy, publish:scan, :image |
| `dotnet-build-stylecop-unit-tests-all-all.yaml` | 6 | build:build, linting:stylecop, unit-tests:unit, sca:tests, publish:all, :all |
| `dotnet-build-stylecop-unit-tests-all-build-image.yaml` | 7 | build:build, linting:stylecop, unit-tests:unit, sca:tests, publish:all, :build, :image |
| `dotnet-build-stylecop-unit-tests-all-none.yaml` | 5 | build:build, linting:stylecop, unit-tests:unit, sca:tests, publish:all |
| `dotnet-build-stylecop-unit-tests-all-push-acr.yaml` | 7 | build:build, linting:stylecop, unit-tests:unit, sca:tests, publish:all, :push, :acr |
| `dotnet-build-stylecop-unit-tests-all-scan-image.yaml` | 7 | build:build, linting:stylecop, unit-tests:unit, sca:tests, publish:all, :scan, :image |
| `dotnet-build-stylecop-unit-tests-none-all.yaml` | 5 | build:build, linting:stylecop, unit-tests:unit, sca:tests, :all |
| `dotnet-build-stylecop-unit-tests-none-build-image.yaml` | 6 | build:build, linting:stylecop, unit-tests:unit, sca:tests, :build, :image |
| `dotnet-build-stylecop-unit-tests-none-push-acr.yaml` | 6 | build:build, linting:stylecop, unit-tests:unit, sca:tests, :push, :acr |
| `dotnet-build-stylecop-unit-tests-none-scan-image.yaml` | 6 | build:build, linting:stylecop, unit-tests:unit, sca:tests, :scan, :image |
| `dotnet-build-stylecop-unit-tests-sonarqube-all.yaml` | 6 | build:build, linting:stylecop, unit-tests:unit, sca:tests, publish:sonarqube, :all |
| `dotnet-build-stylecop-unit-tests-sonarqube-build-image.yaml` | 7 | build:build, linting:stylecop, unit-tests:unit, sca:tests, publish:sonarqube, :build, :image |
| `dotnet-build-stylecop-unit-tests-sonarqube-none.yaml` | 5 | build:build, linting:stylecop, unit-tests:unit, sca:tests, publish:sonarqube |
| `dotnet-build-stylecop-unit-tests-sonarqube-push-acr.yaml` | 7 | build:build, linting:stylecop, unit-tests:unit, sca:tests, publish:sonarqube, :push, :acr |
| `dotnet-build-stylecop-unit-tests-sonarqube-scan-image.yaml` | 7 | build:build, linting:stylecop, unit-tests:unit, sca:tests, publish:sonarqube, :scan, :image |
| `dotnet-build-stylecop-unit-tests-trivy-all.yaml` | 6 | build:build, linting:stylecop, unit-tests:unit, sca:tests, publish:trivy, :all |
| `dotnet-build-stylecop-unit-tests-trivy-build-image.yaml` | 7 | build:build, linting:stylecop, unit-tests:unit, sca:tests, publish:trivy, :build, :image |
| `dotnet-build-stylecop-unit-tests-trivy-none.yaml` | 5 | build:build, linting:stylecop, unit-tests:unit, sca:tests, publish:trivy |
| `dotnet-build-stylecop-unit-tests-trivy-push-acr.yaml` | 7 | build:build, linting:stylecop, unit-tests:unit, sca:tests, publish:trivy, :push, :acr |
| `dotnet-build-stylecop-unit-tests-trivy-scan-image.yaml` | 7 | build:build, linting:stylecop, unit-tests:unit, sca:tests, publish:trivy, :scan, :image |
| `dotnet-none-linting-unit-tests-all-all.yaml` | 5 | linting:linting, unit-tests:unit, sca:tests, publish:all, :all |
| `dotnet-none-linting-unit-tests-all-build-image.yaml` | 6 | linting:linting, unit-tests:unit, sca:tests, publish:all, :build, :image |
| `dotnet-none-linting-unit-tests-all-push-acr.yaml` | 6 | linting:linting, unit-tests:unit, sca:tests, publish:all, :push, :acr |
| `dotnet-none-linting-unit-tests-all-scan-image.yaml` | 6 | linting:linting, unit-tests:unit, sca:tests, publish:all, :scan, :image |
| `dotnet-none-linting-unit-tests-none-build-image.yaml` | 5 | linting:linting, unit-tests:unit, sca:tests, :build, :image |
| `dotnet-none-linting-unit-tests-none-push-acr.yaml` | 5 | linting:linting, unit-tests:unit, sca:tests, :push, :acr |
| `dotnet-none-linting-unit-tests-none-scan-image.yaml` | 5 | linting:linting, unit-tests:unit, sca:tests, :scan, :image |
| `dotnet-none-linting-unit-tests-sonarqube-all.yaml` | 5 | linting:linting, unit-tests:unit, sca:tests, publish:sonarqube, :all |
| `dotnet-none-linting-unit-tests-sonarqube-build-image.yaml` | 6 | linting:linting, unit-tests:unit, sca:tests, publish:sonarqube, :build, :image |
| `dotnet-none-linting-unit-tests-sonarqube-push-acr.yaml` | 6 | linting:linting, unit-tests:unit, sca:tests, publish:sonarqube, :push, :acr |
| `dotnet-none-linting-unit-tests-sonarqube-scan-image.yaml` | 6 | linting:linting, unit-tests:unit, sca:tests, publish:sonarqube, :scan, :image |
| `dotnet-none-linting-unit-tests-trivy-all.yaml` | 5 | linting:linting, unit-tests:unit, sca:tests, publish:trivy, :all |
| `dotnet-none-linting-unit-tests-trivy-build-image.yaml` | 6 | linting:linting, unit-tests:unit, sca:tests, publish:trivy, :build, :image |
| `dotnet-none-linting-unit-tests-trivy-push-acr.yaml` | 6 | linting:linting, unit-tests:unit, sca:tests, publish:trivy, :push, :acr |
| `dotnet-none-linting-unit-tests-trivy-scan-image.yaml` | 6 | linting:linting, unit-tests:unit, sca:tests, publish:trivy, :scan, :image |
| `dotnet-none-none-unit-tests-all-build-image.yaml` | 5 | unit-tests:unit, sca:tests, publish:all, :build, :image |
| `dotnet-none-none-unit-tests-all-push-acr.yaml` | 5 | unit-tests:unit, sca:tests, publish:all, :push, :acr |
| `dotnet-none-none-unit-tests-all-scan-image.yaml` | 5 | unit-tests:unit, sca:tests, publish:all, :scan, :image |
| `dotnet-none-none-unit-tests-sonarqube-build-image.yaml` | 5 | unit-tests:unit, sca:tests, publish:sonarqube, :build, :image |
| `dotnet-none-none-unit-tests-sonarqube-push-acr.yaml` | 5 | unit-tests:unit, sca:tests, publish:sonarqube, :push, :acr |
| `dotnet-none-none-unit-tests-sonarqube-scan-image.yaml` | 5 | unit-tests:unit, sca:tests, publish:sonarqube, :scan, :image |
| `dotnet-none-none-unit-tests-trivy-build-image.yaml` | 5 | unit-tests:unit, sca:tests, publish:trivy, :build, :image |
| `dotnet-none-none-unit-tests-trivy-push-acr.yaml` | 5 | unit-tests:unit, sca:tests, publish:trivy, :push, :acr |
| `dotnet-none-none-unit-tests-trivy-scan-image.yaml` | 5 | unit-tests:unit, sca:tests, publish:trivy, :scan, :image |
| `dotnet-none-roslyn-unit-tests-all-all.yaml` | 5 | linting:roslyn, unit-tests:unit, sca:tests, publish:all, :all |
| `dotnet-none-roslyn-unit-tests-all-build-image.yaml` | 6 | linting:roslyn, unit-tests:unit, sca:tests, publish:all, :build, :image |
| `dotnet-none-roslyn-unit-tests-all-push-acr.yaml` | 6 | linting:roslyn, unit-tests:unit, sca:tests, publish:all, :push, :acr |
| `dotnet-none-roslyn-unit-tests-all-scan-image.yaml` | 6 | linting:roslyn, unit-tests:unit, sca:tests, publish:all, :scan, :image |
| `dotnet-none-roslyn-unit-tests-none-build-image.yaml` | 5 | linting:roslyn, unit-tests:unit, sca:tests, :build, :image |
| `dotnet-none-roslyn-unit-tests-none-push-acr.yaml` | 5 | linting:roslyn, unit-tests:unit, sca:tests, :push, :acr |
| `dotnet-none-roslyn-unit-tests-none-scan-image.yaml` | 5 | linting:roslyn, unit-tests:unit, sca:tests, :scan, :image |
| `dotnet-none-roslyn-unit-tests-sonarqube-all.yaml` | 5 | linting:roslyn, unit-tests:unit, sca:tests, publish:sonarqube, :all |
| `dotnet-none-roslyn-unit-tests-sonarqube-build-image.yaml` | 6 | linting:roslyn, unit-tests:unit, sca:tests, publish:sonarqube, :build, :image |
| `dotnet-none-roslyn-unit-tests-sonarqube-push-acr.yaml` | 6 | linting:roslyn, unit-tests:unit, sca:tests, publish:sonarqube, :push, :acr |
| `dotnet-none-roslyn-unit-tests-sonarqube-scan-image.yaml` | 6 | linting:roslyn, unit-tests:unit, sca:tests, publish:sonarqube, :scan, :image |
| `dotnet-none-roslyn-unit-tests-trivy-all.yaml` | 5 | linting:roslyn, unit-tests:unit, sca:tests, publish:trivy, :all |
| `dotnet-none-roslyn-unit-tests-trivy-build-image.yaml` | 6 | linting:roslyn, unit-tests:unit, sca:tests, publish:trivy, :build, :image |
| `dotnet-none-roslyn-unit-tests-trivy-push-acr.yaml` | 6 | linting:roslyn, unit-tests:unit, sca:tests, publish:trivy, :push, :acr |
| `dotnet-none-roslyn-unit-tests-trivy-scan-image.yaml` | 6 | linting:roslyn, unit-tests:unit, sca:tests, publish:trivy, :scan, :image |
| `dotnet-none-stylecop-unit-tests-all-all.yaml` | 5 | linting:stylecop, unit-tests:unit, sca:tests, publish:all, :all |
| `dotnet-none-stylecop-unit-tests-all-build-image.yaml` | 6 | linting:stylecop, unit-tests:unit, sca:tests, publish:all, :build, :image |
| `dotnet-none-stylecop-unit-tests-all-push-acr.yaml` | 6 | linting:stylecop, unit-tests:unit, sca:tests, publish:all, :push, :acr |
| `dotnet-none-stylecop-unit-tests-all-scan-image.yaml` | 6 | linting:stylecop, unit-tests:unit, sca:tests, publish:all, :scan, :image |
| `dotnet-none-stylecop-unit-tests-none-build-image.yaml` | 5 | linting:stylecop, unit-tests:unit, sca:tests, :build, :image |
| `dotnet-none-stylecop-unit-tests-none-push-acr.yaml` | 5 | linting:stylecop, unit-tests:unit, sca:tests, :push, :acr |
| `dotnet-none-stylecop-unit-tests-none-scan-image.yaml` | 5 | linting:stylecop, unit-tests:unit, sca:tests, :scan, :image |
| `dotnet-none-stylecop-unit-tests-sonarqube-all.yaml` | 5 | linting:stylecop, unit-tests:unit, sca:tests, publish:sonarqube, :all |
| `dotnet-none-stylecop-unit-tests-sonarqube-build-image.yaml` | 6 | linting:stylecop, unit-tests:unit, sca:tests, publish:sonarqube, :build, :image |
| `dotnet-none-stylecop-unit-tests-sonarqube-push-acr.yaml` | 6 | linting:stylecop, unit-tests:unit, sca:tests, publish:sonarqube, :push, :acr |
| `dotnet-none-stylecop-unit-tests-sonarqube-scan-image.yaml` | 6 | linting:stylecop, unit-tests:unit, sca:tests, publish:sonarqube, :scan, :image |
| `dotnet-none-stylecop-unit-tests-trivy-all.yaml` | 5 | linting:stylecop, unit-tests:unit, sca:tests, publish:trivy, :all |
| `dotnet-none-stylecop-unit-tests-trivy-build-image.yaml` | 6 | linting:stylecop, unit-tests:unit, sca:tests, publish:trivy, :build, :image |
| `dotnet-none-stylecop-unit-tests-trivy-push-acr.yaml` | 6 | linting:stylecop, unit-tests:unit, sca:tests, publish:trivy, :push, :acr |
| `dotnet-none-stylecop-unit-tests-trivy-scan-image.yaml` | 6 | linting:stylecop, unit-tests:unit, sca:tests, publish:trivy, :scan, :image |

---

## Usage Example

```yaml
# File: azure-pipelines.yml

extends:
  template: profiles/dotnet/dotnet-build-linting-none-all-all.yaml@templates
  parameters:
    applicationFolder: 'src/MyApp'
    dotnetVersion: '8.0.x'
    # Add more parameters as needed
```

---

## Profile Naming

```
dotnet-<build>-<linting>-<unit-tests>-<sca>-<publish>.yaml
```

**Stage Options**:

- **linting**: `linting` (all), `stylecop`, `roslyn`, `dotnet-format`, `none`
- **sca**: `sonarqube`, `trivy`, `all`, `none`
- **publish**: `all`, `build-image`, `scan-image`, `push-acr`, `simple`, `none`

---

## Quick Selection

| Use Case | Recommended Profile |
|----------|-------------------|
| PR Validation | `dotnet-build-linting-none-none-none.yaml` |
| Feature Branch | `dotnet-build-linting-unit-tests-none-none.yaml` |
| Main Branch | `dotnet-build-linting-unit-tests-sonarqube-none.yaml` |
| Production | `dotnet-build-linting-unit-tests-all-all.yaml` |

---

For detailed parameter documentation, see the main README: `../README.md`
