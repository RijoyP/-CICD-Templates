# REACT Pipeline Profiles

**Total Profiles**: 320  
**Generated**: 2025-10-13 07:42:49

---

## Available Profiles


###  Basic (35 profiles)
> Fast CI - Build and basic checks

| Profile | Stages | Description |
|---------|--------|-------------|

| `react-build-eslint-none-none-none.yaml` | 2 | build:build, linting:eslint |
| `react-build-linting-none-none-none.yaml` | 2 | build:build, linting:linting |
| `react-build-none-none-all-none.yaml` | 2 | build:build, sca:all |
| `react-build-none-none-none-all.yaml` | 2 | build:build, publish:all |
| `react-build-none-none-none-none.yaml` | 1 | build:build |
| `react-build-none-none-sonarqube-none.yaml` | 2 | build:build, sca:sonarqube |
| `react-build-none-none-trivy-none.yaml` | 2 | build:build, sca:trivy |
| `react-build-prettier-none-none-none.yaml` | 2 | build:build, linting:prettier |
| `react-none-eslint-none-all-none.yaml` | 2 | linting:eslint, sca:all |
| `react-none-eslint-none-none-all.yaml` | 2 | linting:eslint, publish:all |
| `react-none-eslint-none-none-none.yaml` | 1 | linting:eslint |
| `react-none-eslint-none-sonarqube-none.yaml` | 2 | linting:eslint, sca:sonarqube |
| `react-none-eslint-none-trivy-none.yaml` | 2 | linting:eslint, sca:trivy |
| `react-none-linting-none-all-none.yaml` | 2 | linting:linting, sca:all |
| `react-none-linting-none-none-all.yaml` | 2 | linting:linting, publish:all |
| `react-none-linting-none-none-none.yaml` | 1 | linting:linting |
| `react-none-linting-none-sonarqube-none.yaml` | 2 | linting:linting, sca:sonarqube |
| `react-none-linting-none-trivy-none.yaml` | 2 | linting:linting, sca:trivy |
| `react-none-none-none-all-all.yaml` | 2 | sca:all, publish:all |
| `react-none-none-none-all-none.yaml` | 1 | sca:all |
| `react-none-none-none-none-all.yaml` | 1 | publish:all |
| `react-none-none-none-none-build-image.yaml` | 2 | publish:build, :image |
| `react-none-none-none-none-none.yaml` | 0 | Minimal pipeline |
| `react-none-none-none-none-push-acr.yaml` | 2 | publish:push, :acr |
| `react-none-none-none-none-scan-image.yaml` | 2 | publish:scan, :image |
| `react-none-none-none-sonarqube-all.yaml` | 2 | sca:sonarqube, publish:all |
| `react-none-none-none-sonarqube-none.yaml` | 1 | sca:sonarqube |
| `react-none-none-none-trivy-all.yaml` | 2 | sca:trivy, publish:all |
| `react-none-none-none-trivy-none.yaml` | 1 | sca:trivy |
| `react-none-none-unit-tests-none-none.yaml` | 2 | unit-tests:unit, sca:tests |
| `react-none-prettier-none-all-none.yaml` | 2 | linting:prettier, sca:all |
| `react-none-prettier-none-none-all.yaml` | 2 | linting:prettier, publish:all |
| `react-none-prettier-none-none-none.yaml` | 1 | linting:prettier |
| `react-none-prettier-none-sonarqube-none.yaml` | 2 | linting:prettier, sca:sonarqube |
| `react-none-prettier-none-trivy-none.yaml` | 2 | linting:prettier, sca:trivy |

###  Standard (53 profiles)
> Development - Build, Linting, Tests

| Profile | Stages | Description |
|---------|--------|-------------|

| `react-build-eslint-none-all-none.yaml` | 3 | build:build, linting:eslint, sca:all |
| `react-build-eslint-none-none-all.yaml` | 3 | build:build, linting:eslint, publish:all |
| `react-build-eslint-none-sonarqube-none.yaml` | 3 | build:build, linting:eslint, sca:sonarqube |
| `react-build-eslint-none-trivy-none.yaml` | 3 | build:build, linting:eslint, sca:trivy |
| `react-build-linting-none-all-none.yaml` | 3 | build:build, linting:linting, sca:all |
| `react-build-linting-none-none-all.yaml` | 3 | build:build, linting:linting, publish:all |
| `react-build-linting-none-sonarqube-none.yaml` | 3 | build:build, linting:linting, sca:sonarqube |
| `react-build-linting-none-trivy-none.yaml` | 3 | build:build, linting:linting, sca:trivy |
| `react-build-none-none-all-all.yaml` | 3 | build:build, sca:all, publish:all |
| `react-build-none-none-none-build-image.yaml` | 3 | build:build, publish:build, :image |
| `react-build-none-none-none-push-acr.yaml` | 3 | build:build, publish:push, :acr |
| `react-build-none-none-none-scan-image.yaml` | 3 | build:build, publish:scan, :image |
| `react-build-none-none-sonarqube-all.yaml` | 3 | build:build, sca:sonarqube, publish:all |
| `react-build-none-none-trivy-all.yaml` | 3 | build:build, sca:trivy, publish:all |
| `react-build-none-unit-tests-none-none.yaml` | 3 | build:build, unit-tests:unit, sca:tests |
| `react-build-prettier-none-all-none.yaml` | 3 | build:build, linting:prettier, sca:all |
| `react-build-prettier-none-none-all.yaml` | 3 | build:build, linting:prettier, publish:all |
| `react-build-prettier-none-sonarqube-none.yaml` | 3 | build:build, linting:prettier, sca:sonarqube |
| `react-build-prettier-none-trivy-none.yaml` | 3 | build:build, linting:prettier, sca:trivy |
| `react-none-eslint-none-all-all.yaml` | 3 | linting:eslint, sca:all, publish:all |
| `react-none-eslint-none-none-build-image.yaml` | 3 | linting:eslint, publish:build, :image |
| `react-none-eslint-none-none-push-acr.yaml` | 3 | linting:eslint, publish:push, :acr |
| `react-none-eslint-none-none-scan-image.yaml` | 3 | linting:eslint, publish:scan, :image |
| `react-none-eslint-none-sonarqube-all.yaml` | 3 | linting:eslint, sca:sonarqube, publish:all |
| `react-none-eslint-none-trivy-all.yaml` | 3 | linting:eslint, sca:trivy, publish:all |
| `react-none-eslint-unit-tests-none-none.yaml` | 3 | linting:eslint, unit-tests:unit, sca:tests |
| `react-none-linting-none-all-all.yaml` | 3 | linting:linting, sca:all, publish:all |
| `react-none-linting-none-none-build-image.yaml` | 3 | linting:linting, publish:build, :image |
| `react-none-linting-none-none-push-acr.yaml` | 3 | linting:linting, publish:push, :acr |
| `react-none-linting-none-none-scan-image.yaml` | 3 | linting:linting, publish:scan, :image |
| `react-none-linting-none-sonarqube-all.yaml` | 3 | linting:linting, sca:sonarqube, publish:all |
| `react-none-linting-none-trivy-all.yaml` | 3 | linting:linting, sca:trivy, publish:all |
| `react-none-linting-unit-tests-none-none.yaml` | 3 | linting:linting, unit-tests:unit, sca:tests |
| `react-none-none-none-all-build-image.yaml` | 3 | sca:all, publish:build, :image |
| `react-none-none-none-all-push-acr.yaml` | 3 | sca:all, publish:push, :acr |
| `react-none-none-none-all-scan-image.yaml` | 3 | sca:all, publish:scan, :image |
| `react-none-none-none-sonarqube-build-image.yaml` | 3 | sca:sonarqube, publish:build, :image |
| `react-none-none-none-sonarqube-push-acr.yaml` | 3 | sca:sonarqube, publish:push, :acr |
| `react-none-none-none-sonarqube-scan-image.yaml` | 3 | sca:sonarqube, publish:scan, :image |
| `react-none-none-none-trivy-build-image.yaml` | 3 | sca:trivy, publish:build, :image |
| `react-none-none-none-trivy-push-acr.yaml` | 3 | sca:trivy, publish:push, :acr |
| `react-none-none-none-trivy-scan-image.yaml` | 3 | sca:trivy, publish:scan, :image |
| `react-none-none-unit-tests-all-none.yaml` | 3 | unit-tests:unit, sca:tests, publish:all |
| `react-none-none-unit-tests-none-all.yaml` | 3 | unit-tests:unit, sca:tests, :all |
| `react-none-none-unit-tests-sonarqube-none.yaml` | 3 | unit-tests:unit, sca:tests, publish:sonarqube |
| `react-none-none-unit-tests-trivy-none.yaml` | 3 | unit-tests:unit, sca:tests, publish:trivy |
| `react-none-prettier-none-all-all.yaml` | 3 | linting:prettier, sca:all, publish:all |
| `react-none-prettier-none-none-build-image.yaml` | 3 | linting:prettier, publish:build, :image |
| `react-none-prettier-none-none-push-acr.yaml` | 3 | linting:prettier, publish:push, :acr |
| `react-none-prettier-none-none-scan-image.yaml` | 3 | linting:prettier, publish:scan, :image |
| `react-none-prettier-none-sonarqube-all.yaml` | 3 | linting:prettier, sca:sonarqube, publish:all |
| `react-none-prettier-none-trivy-all.yaml` | 3 | linting:prettier, sca:trivy, publish:all |
| `react-none-prettier-unit-tests-none-none.yaml` | 3 | linting:prettier, unit-tests:unit, sca:tests |

###  Advanced (79 profiles)
> Security - Adds SCA scanning

| Profile | Stages | Description |
|---------|--------|-------------|

| `react-build-eslint-none-all-all.yaml` | 4 | build:build, linting:eslint, sca:all, publish:all |
| `react-build-eslint-none-none-build-image.yaml` | 4 | build:build, linting:eslint, publish:build, :image |
| `react-build-eslint-none-none-push-acr.yaml` | 4 | build:build, linting:eslint, publish:push, :acr |
| `react-build-eslint-none-none-scan-image.yaml` | 4 | build:build, linting:eslint, publish:scan, :image |
| `react-build-eslint-none-sonarqube-all.yaml` | 4 | build:build, linting:eslint, sca:sonarqube, publish:all |
| `react-build-eslint-none-trivy-all.yaml` | 4 | build:build, linting:eslint, sca:trivy, publish:all |
| `react-build-eslint-unit-tests-none-none.yaml` | 4 | build:build, linting:eslint, unit-tests:unit, sca:tests |
| `react-build-linting-none-all-all.yaml` | 4 | build:build, linting:linting, sca:all, publish:all |
| `react-build-linting-none-none-build-image.yaml` | 4 | build:build, linting:linting, publish:build, :image |
| `react-build-linting-none-none-push-acr.yaml` | 4 | build:build, linting:linting, publish:push, :acr |
| `react-build-linting-none-none-scan-image.yaml` | 4 | build:build, linting:linting, publish:scan, :image |
| `react-build-linting-none-sonarqube-all.yaml` | 4 | build:build, linting:linting, sca:sonarqube, publish:all |
| `react-build-linting-none-trivy-all.yaml` | 4 | build:build, linting:linting, sca:trivy, publish:all |
| `react-build-linting-unit-tests-none-none.yaml` | 4 | build:build, linting:linting, unit-tests:unit, sca:tests |
| `react-build-none-none-all-build-image.yaml` | 4 | build:build, sca:all, publish:build, :image |
| `react-build-none-none-all-push-acr.yaml` | 4 | build:build, sca:all, publish:push, :acr |
| `react-build-none-none-all-scan-image.yaml` | 4 | build:build, sca:all, publish:scan, :image |
| `react-build-none-none-sonarqube-build-image.yaml` | 4 | build:build, sca:sonarqube, publish:build, :image |
| `react-build-none-none-sonarqube-push-acr.yaml` | 4 | build:build, sca:sonarqube, publish:push, :acr |
| `react-build-none-none-sonarqube-scan-image.yaml` | 4 | build:build, sca:sonarqube, publish:scan, :image |
| `react-build-none-none-trivy-build-image.yaml` | 4 | build:build, sca:trivy, publish:build, :image |
| `react-build-none-none-trivy-push-acr.yaml` | 4 | build:build, sca:trivy, publish:push, :acr |
| `react-build-none-none-trivy-scan-image.yaml` | 4 | build:build, sca:trivy, publish:scan, :image |
| `react-build-none-unit-tests-all-none.yaml` | 4 | build:build, unit-tests:unit, sca:tests, publish:all |
| `react-build-none-unit-tests-none-all.yaml` | 4 | build:build, unit-tests:unit, sca:tests, :all |
| `react-build-none-unit-tests-sonarqube-none.yaml` | 4 | build:build, unit-tests:unit, sca:tests, publish:sonarqube |
| `react-build-none-unit-tests-trivy-none.yaml` | 4 | build:build, unit-tests:unit, sca:tests, publish:trivy |
| `react-build-prettier-none-all-all.yaml` | 4 | build:build, linting:prettier, sca:all, publish:all |
| `react-build-prettier-none-none-build-image.yaml` | 4 | build:build, linting:prettier, publish:build, :image |
| `react-build-prettier-none-none-push-acr.yaml` | 4 | build:build, linting:prettier, publish:push, :acr |
| `react-build-prettier-none-none-scan-image.yaml` | 4 | build:build, linting:prettier, publish:scan, :image |
| `react-build-prettier-none-sonarqube-all.yaml` | 4 | build:build, linting:prettier, sca:sonarqube, publish:all |
| `react-build-prettier-none-trivy-all.yaml` | 4 | build:build, linting:prettier, sca:trivy, publish:all |
| `react-build-prettier-unit-tests-none-none.yaml` | 4 | build:build, linting:prettier, unit-tests:unit, sca:tests |
| `react-none-eslint-none-all-build-image.yaml` | 4 | linting:eslint, sca:all, publish:build, :image |
| `react-none-eslint-none-all-push-acr.yaml` | 4 | linting:eslint, sca:all, publish:push, :acr |
| `react-none-eslint-none-all-scan-image.yaml` | 4 | linting:eslint, sca:all, publish:scan, :image |
| `react-none-eslint-none-sonarqube-build-image.yaml` | 4 | linting:eslint, sca:sonarqube, publish:build, :image |
| `react-none-eslint-none-sonarqube-push-acr.yaml` | 4 | linting:eslint, sca:sonarqube, publish:push, :acr |
| `react-none-eslint-none-sonarqube-scan-image.yaml` | 4 | linting:eslint, sca:sonarqube, publish:scan, :image |
| `react-none-eslint-none-trivy-build-image.yaml` | 4 | linting:eslint, sca:trivy, publish:build, :image |
| `react-none-eslint-none-trivy-push-acr.yaml` | 4 | linting:eslint, sca:trivy, publish:push, :acr |
| `react-none-eslint-none-trivy-scan-image.yaml` | 4 | linting:eslint, sca:trivy, publish:scan, :image |
| `react-none-eslint-unit-tests-all-none.yaml` | 4 | linting:eslint, unit-tests:unit, sca:tests, publish:all |
| `react-none-eslint-unit-tests-none-all.yaml` | 4 | linting:eslint, unit-tests:unit, sca:tests, :all |
| `react-none-eslint-unit-tests-sonarqube-none.yaml` | 4 | linting:eslint, unit-tests:unit, sca:tests, publish:sonarqube |
| `react-none-eslint-unit-tests-trivy-none.yaml` | 4 | linting:eslint, unit-tests:unit, sca:tests, publish:trivy |
| `react-none-linting-none-all-build-image.yaml` | 4 | linting:linting, sca:all, publish:build, :image |
| `react-none-linting-none-all-push-acr.yaml` | 4 | linting:linting, sca:all, publish:push, :acr |
| `react-none-linting-none-all-scan-image.yaml` | 4 | linting:linting, sca:all, publish:scan, :image |
| `react-none-linting-none-sonarqube-build-image.yaml` | 4 | linting:linting, sca:sonarqube, publish:build, :image |
| `react-none-linting-none-sonarqube-push-acr.yaml` | 4 | linting:linting, sca:sonarqube, publish:push, :acr |
| `react-none-linting-none-sonarqube-scan-image.yaml` | 4 | linting:linting, sca:sonarqube, publish:scan, :image |
| `react-none-linting-none-trivy-build-image.yaml` | 4 | linting:linting, sca:trivy, publish:build, :image |
| `react-none-linting-none-trivy-push-acr.yaml` | 4 | linting:linting, sca:trivy, publish:push, :acr |
| `react-none-linting-none-trivy-scan-image.yaml` | 4 | linting:linting, sca:trivy, publish:scan, :image |
| `react-none-linting-unit-tests-all-none.yaml` | 4 | linting:linting, unit-tests:unit, sca:tests, publish:all |
| `react-none-linting-unit-tests-none-all.yaml` | 4 | linting:linting, unit-tests:unit, sca:tests, :all |
| `react-none-linting-unit-tests-sonarqube-none.yaml` | 4 | linting:linting, unit-tests:unit, sca:tests, publish:sonarqube |
| `react-none-linting-unit-tests-trivy-none.yaml` | 4 | linting:linting, unit-tests:unit, sca:tests, publish:trivy |
| `react-none-none-unit-tests-all-all.yaml` | 4 | unit-tests:unit, sca:tests, publish:all, :all |
| `react-none-none-unit-tests-none-build-image.yaml` | 4 | unit-tests:unit, sca:tests, :build, :image |
| `react-none-none-unit-tests-none-push-acr.yaml` | 4 | unit-tests:unit, sca:tests, :push, :acr |
| `react-none-none-unit-tests-none-scan-image.yaml` | 4 | unit-tests:unit, sca:tests, :scan, :image |
| `react-none-none-unit-tests-sonarqube-all.yaml` | 4 | unit-tests:unit, sca:tests, publish:sonarqube, :all |
| `react-none-none-unit-tests-trivy-all.yaml` | 4 | unit-tests:unit, sca:tests, publish:trivy, :all |
| `react-none-prettier-none-all-build-image.yaml` | 4 | linting:prettier, sca:all, publish:build, :image |
| `react-none-prettier-none-all-push-acr.yaml` | 4 | linting:prettier, sca:all, publish:push, :acr |
| `react-none-prettier-none-all-scan-image.yaml` | 4 | linting:prettier, sca:all, publish:scan, :image |
| `react-none-prettier-none-sonarqube-build-image.yaml` | 4 | linting:prettier, sca:sonarqube, publish:build, :image |
| `react-none-prettier-none-sonarqube-push-acr.yaml` | 4 | linting:prettier, sca:sonarqube, publish:push, :acr |
| `react-none-prettier-none-sonarqube-scan-image.yaml` | 4 | linting:prettier, sca:sonarqube, publish:scan, :image |
| `react-none-prettier-none-trivy-build-image.yaml` | 4 | linting:prettier, sca:trivy, publish:build, :image |
| `react-none-prettier-none-trivy-push-acr.yaml` | 4 | linting:prettier, sca:trivy, publish:push, :acr |
| `react-none-prettier-none-trivy-scan-image.yaml` | 4 | linting:prettier, sca:trivy, publish:scan, :image |
| `react-none-prettier-unit-tests-all-none.yaml` | 4 | linting:prettier, unit-tests:unit, sca:tests, publish:all |
| `react-none-prettier-unit-tests-none-all.yaml` | 4 | linting:prettier, unit-tests:unit, sca:tests, :all |
| `react-none-prettier-unit-tests-sonarqube-none.yaml` | 4 | linting:prettier, unit-tests:unit, sca:tests, publish:sonarqube |
| `react-none-prettier-unit-tests-trivy-none.yaml` | 4 | linting:prettier, unit-tests:unit, sca:tests, publish:trivy |

###  Complete (153 profiles)
> Production - Full pipeline with Docker

| Profile | Stages | Description |
|---------|--------|-------------|

| `react-build-eslint-none-all-build-image.yaml` | 5 | build:build, linting:eslint, sca:all, publish:build, :image |
| `react-build-eslint-none-all-push-acr.yaml` | 5 | build:build, linting:eslint, sca:all, publish:push, :acr |
| `react-build-eslint-none-all-scan-image.yaml` | 5 | build:build, linting:eslint, sca:all, publish:scan, :image |
| `react-build-eslint-none-sonarqube-build-image.yaml` | 5 | build:build, linting:eslint, sca:sonarqube, publish:build, :image |
| `react-build-eslint-none-sonarqube-push-acr.yaml` | 5 | build:build, linting:eslint, sca:sonarqube, publish:push, :acr |
| `react-build-eslint-none-sonarqube-scan-image.yaml` | 5 | build:build, linting:eslint, sca:sonarqube, publish:scan, :image |
| `react-build-eslint-none-trivy-build-image.yaml` | 5 | build:build, linting:eslint, sca:trivy, publish:build, :image |
| `react-build-eslint-none-trivy-push-acr.yaml` | 5 | build:build, linting:eslint, sca:trivy, publish:push, :acr |
| `react-build-eslint-none-trivy-scan-image.yaml` | 5 | build:build, linting:eslint, sca:trivy, publish:scan, :image |
| `react-build-eslint-unit-tests-all-all.yaml` | 6 | build:build, linting:eslint, unit-tests:unit, sca:tests, publish:all, :all |
| `react-build-eslint-unit-tests-all-build-image.yaml` | 7 | build:build, linting:eslint, unit-tests:unit, sca:tests, publish:all, :build, :image |
| `react-build-eslint-unit-tests-all-none.yaml` | 5 | build:build, linting:eslint, unit-tests:unit, sca:tests, publish:all |
| `react-build-eslint-unit-tests-all-push-acr.yaml` | 7 | build:build, linting:eslint, unit-tests:unit, sca:tests, publish:all, :push, :acr |
| `react-build-eslint-unit-tests-all-scan-image.yaml` | 7 | build:build, linting:eslint, unit-tests:unit, sca:tests, publish:all, :scan, :image |
| `react-build-eslint-unit-tests-none-all.yaml` | 5 | build:build, linting:eslint, unit-tests:unit, sca:tests, :all |
| `react-build-eslint-unit-tests-none-build-image.yaml` | 6 | build:build, linting:eslint, unit-tests:unit, sca:tests, :build, :image |
| `react-build-eslint-unit-tests-none-push-acr.yaml` | 6 | build:build, linting:eslint, unit-tests:unit, sca:tests, :push, :acr |
| `react-build-eslint-unit-tests-none-scan-image.yaml` | 6 | build:build, linting:eslint, unit-tests:unit, sca:tests, :scan, :image |
| `react-build-eslint-unit-tests-sonarqube-all.yaml` | 6 | build:build, linting:eslint, unit-tests:unit, sca:tests, publish:sonarqube, :all |
| `react-build-eslint-unit-tests-sonarqube-build-image.yaml` | 7 | build:build, linting:eslint, unit-tests:unit, sca:tests, publish:sonarqube, :build, :image |
| `react-build-eslint-unit-tests-sonarqube-none.yaml` | 5 | build:build, linting:eslint, unit-tests:unit, sca:tests, publish:sonarqube |
| `react-build-eslint-unit-tests-sonarqube-push-acr.yaml` | 7 | build:build, linting:eslint, unit-tests:unit, sca:tests, publish:sonarqube, :push, :acr |
| `react-build-eslint-unit-tests-sonarqube-scan-image.yaml` | 7 | build:build, linting:eslint, unit-tests:unit, sca:tests, publish:sonarqube, :scan, :image |
| `react-build-eslint-unit-tests-trivy-all.yaml` | 6 | build:build, linting:eslint, unit-tests:unit, sca:tests, publish:trivy, :all |
| `react-build-eslint-unit-tests-trivy-build-image.yaml` | 7 | build:build, linting:eslint, unit-tests:unit, sca:tests, publish:trivy, :build, :image |
| `react-build-eslint-unit-tests-trivy-none.yaml` | 5 | build:build, linting:eslint, unit-tests:unit, sca:tests, publish:trivy |
| `react-build-eslint-unit-tests-trivy-push-acr.yaml` | 7 | build:build, linting:eslint, unit-tests:unit, sca:tests, publish:trivy, :push, :acr |
| `react-build-eslint-unit-tests-trivy-scan-image.yaml` | 7 | build:build, linting:eslint, unit-tests:unit, sca:tests, publish:trivy, :scan, :image |
| `react-build-linting-none-all-build-image.yaml` | 5 | build:build, linting:linting, sca:all, publish:build, :image |
| `react-build-linting-none-all-push-acr.yaml` | 5 | build:build, linting:linting, sca:all, publish:push, :acr |
| `react-build-linting-none-all-scan-image.yaml` | 5 | build:build, linting:linting, sca:all, publish:scan, :image |
| `react-build-linting-none-sonarqube-build-image.yaml` | 5 | build:build, linting:linting, sca:sonarqube, publish:build, :image |
| `react-build-linting-none-sonarqube-push-acr.yaml` | 5 | build:build, linting:linting, sca:sonarqube, publish:push, :acr |
| `react-build-linting-none-sonarqube-scan-image.yaml` | 5 | build:build, linting:linting, sca:sonarqube, publish:scan, :image |
| `react-build-linting-none-trivy-build-image.yaml` | 5 | build:build, linting:linting, sca:trivy, publish:build, :image |
| `react-build-linting-none-trivy-push-acr.yaml` | 5 | build:build, linting:linting, sca:trivy, publish:push, :acr |
| `react-build-linting-none-trivy-scan-image.yaml` | 5 | build:build, linting:linting, sca:trivy, publish:scan, :image |
| `react-build-linting-unit-tests-all-all.yaml` | 6 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:all, :all |
| `react-build-linting-unit-tests-all-build-image.yaml` | 7 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:all, :build, :image |
| `react-build-linting-unit-tests-all-none.yaml` | 5 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:all |
| `react-build-linting-unit-tests-all-push-acr.yaml` | 7 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:all, :push, :acr |
| `react-build-linting-unit-tests-all-scan-image.yaml` | 7 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:all, :scan, :image |
| `react-build-linting-unit-tests-none-all.yaml` | 5 | build:build, linting:linting, unit-tests:unit, sca:tests, :all |
| `react-build-linting-unit-tests-none-build-image.yaml` | 6 | build:build, linting:linting, unit-tests:unit, sca:tests, :build, :image |
| `react-build-linting-unit-tests-none-push-acr.yaml` | 6 | build:build, linting:linting, unit-tests:unit, sca:tests, :push, :acr |
| `react-build-linting-unit-tests-none-scan-image.yaml` | 6 | build:build, linting:linting, unit-tests:unit, sca:tests, :scan, :image |
| `react-build-linting-unit-tests-sonarqube-all.yaml` | 6 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:sonarqube, :all |
| `react-build-linting-unit-tests-sonarqube-build-image.yaml` | 7 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:sonarqube, :build, :image |
| `react-build-linting-unit-tests-sonarqube-none.yaml` | 5 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:sonarqube |
| `react-build-linting-unit-tests-sonarqube-push-acr.yaml` | 7 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:sonarqube, :push, :acr |
| `react-build-linting-unit-tests-sonarqube-scan-image.yaml` | 7 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:sonarqube, :scan, :image |
| `react-build-linting-unit-tests-trivy-all.yaml` | 6 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:trivy, :all |
| `react-build-linting-unit-tests-trivy-build-image.yaml` | 7 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:trivy, :build, :image |
| `react-build-linting-unit-tests-trivy-none.yaml` | 5 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:trivy |
| `react-build-linting-unit-tests-trivy-push-acr.yaml` | 7 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:trivy, :push, :acr |
| `react-build-linting-unit-tests-trivy-scan-image.yaml` | 7 | build:build, linting:linting, unit-tests:unit, sca:tests, publish:trivy, :scan, :image |
| `react-build-none-unit-tests-all-all.yaml` | 5 | build:build, unit-tests:unit, sca:tests, publish:all, :all |
| `react-build-none-unit-tests-all-build-image.yaml` | 6 | build:build, unit-tests:unit, sca:tests, publish:all, :build, :image |
| `react-build-none-unit-tests-all-push-acr.yaml` | 6 | build:build, unit-tests:unit, sca:tests, publish:all, :push, :acr |
| `react-build-none-unit-tests-all-scan-image.yaml` | 6 | build:build, unit-tests:unit, sca:tests, publish:all, :scan, :image |
| `react-build-none-unit-tests-none-build-image.yaml` | 5 | build:build, unit-tests:unit, sca:tests, :build, :image |
| `react-build-none-unit-tests-none-push-acr.yaml` | 5 | build:build, unit-tests:unit, sca:tests, :push, :acr |
| `react-build-none-unit-tests-none-scan-image.yaml` | 5 | build:build, unit-tests:unit, sca:tests, :scan, :image |
| `react-build-none-unit-tests-sonarqube-all.yaml` | 5 | build:build, unit-tests:unit, sca:tests, publish:sonarqube, :all |
| `react-build-none-unit-tests-sonarqube-build-image.yaml` | 6 | build:build, unit-tests:unit, sca:tests, publish:sonarqube, :build, :image |
| `react-build-none-unit-tests-sonarqube-push-acr.yaml` | 6 | build:build, unit-tests:unit, sca:tests, publish:sonarqube, :push, :acr |
| `react-build-none-unit-tests-sonarqube-scan-image.yaml` | 6 | build:build, unit-tests:unit, sca:tests, publish:sonarqube, :scan, :image |
| `react-build-none-unit-tests-trivy-all.yaml` | 5 | build:build, unit-tests:unit, sca:tests, publish:trivy, :all |
| `react-build-none-unit-tests-trivy-build-image.yaml` | 6 | build:build, unit-tests:unit, sca:tests, publish:trivy, :build, :image |
| `react-build-none-unit-tests-trivy-push-acr.yaml` | 6 | build:build, unit-tests:unit, sca:tests, publish:trivy, :push, :acr |
| `react-build-none-unit-tests-trivy-scan-image.yaml` | 6 | build:build, unit-tests:unit, sca:tests, publish:trivy, :scan, :image |
| `react-build-prettier-none-all-build-image.yaml` | 5 | build:build, linting:prettier, sca:all, publish:build, :image |
| `react-build-prettier-none-all-push-acr.yaml` | 5 | build:build, linting:prettier, sca:all, publish:push, :acr |
| `react-build-prettier-none-all-scan-image.yaml` | 5 | build:build, linting:prettier, sca:all, publish:scan, :image |
| `react-build-prettier-none-sonarqube-build-image.yaml` | 5 | build:build, linting:prettier, sca:sonarqube, publish:build, :image |
| `react-build-prettier-none-sonarqube-push-acr.yaml` | 5 | build:build, linting:prettier, sca:sonarqube, publish:push, :acr |
| `react-build-prettier-none-sonarqube-scan-image.yaml` | 5 | build:build, linting:prettier, sca:sonarqube, publish:scan, :image |
| `react-build-prettier-none-trivy-build-image.yaml` | 5 | build:build, linting:prettier, sca:trivy, publish:build, :image |
| `react-build-prettier-none-trivy-push-acr.yaml` | 5 | build:build, linting:prettier, sca:trivy, publish:push, :acr |
| `react-build-prettier-none-trivy-scan-image.yaml` | 5 | build:build, linting:prettier, sca:trivy, publish:scan, :image |
| `react-build-prettier-unit-tests-all-all.yaml` | 6 | build:build, linting:prettier, unit-tests:unit, sca:tests, publish:all, :all |
| `react-build-prettier-unit-tests-all-build-image.yaml` | 7 | build:build, linting:prettier, unit-tests:unit, sca:tests, publish:all, :build, :image |
| `react-build-prettier-unit-tests-all-none.yaml` | 5 | build:build, linting:prettier, unit-tests:unit, sca:tests, publish:all |
| `react-build-prettier-unit-tests-all-push-acr.yaml` | 7 | build:build, linting:prettier, unit-tests:unit, sca:tests, publish:all, :push, :acr |
| `react-build-prettier-unit-tests-all-scan-image.yaml` | 7 | build:build, linting:prettier, unit-tests:unit, sca:tests, publish:all, :scan, :image |
| `react-build-prettier-unit-tests-none-all.yaml` | 5 | build:build, linting:prettier, unit-tests:unit, sca:tests, :all |
| `react-build-prettier-unit-tests-none-build-image.yaml` | 6 | build:build, linting:prettier, unit-tests:unit, sca:tests, :build, :image |
| `react-build-prettier-unit-tests-none-push-acr.yaml` | 6 | build:build, linting:prettier, unit-tests:unit, sca:tests, :push, :acr |
| `react-build-prettier-unit-tests-none-scan-image.yaml` | 6 | build:build, linting:prettier, unit-tests:unit, sca:tests, :scan, :image |
| `react-build-prettier-unit-tests-sonarqube-all.yaml` | 6 | build:build, linting:prettier, unit-tests:unit, sca:tests, publish:sonarqube, :all |
| `react-build-prettier-unit-tests-sonarqube-build-image.yaml` | 7 | build:build, linting:prettier, unit-tests:unit, sca:tests, publish:sonarqube, :build, :image |
| `react-build-prettier-unit-tests-sonarqube-none.yaml` | 5 | build:build, linting:prettier, unit-tests:unit, sca:tests, publish:sonarqube |
| `react-build-prettier-unit-tests-sonarqube-push-acr.yaml` | 7 | build:build, linting:prettier, unit-tests:unit, sca:tests, publish:sonarqube, :push, :acr |
| `react-build-prettier-unit-tests-sonarqube-scan-image.yaml` | 7 | build:build, linting:prettier, unit-tests:unit, sca:tests, publish:sonarqube, :scan, :image |
| `react-build-prettier-unit-tests-trivy-all.yaml` | 6 | build:build, linting:prettier, unit-tests:unit, sca:tests, publish:trivy, :all |
| `react-build-prettier-unit-tests-trivy-build-image.yaml` | 7 | build:build, linting:prettier, unit-tests:unit, sca:tests, publish:trivy, :build, :image |
| `react-build-prettier-unit-tests-trivy-none.yaml` | 5 | build:build, linting:prettier, unit-tests:unit, sca:tests, publish:trivy |
| `react-build-prettier-unit-tests-trivy-push-acr.yaml` | 7 | build:build, linting:prettier, unit-tests:unit, sca:tests, publish:trivy, :push, :acr |
| `react-build-prettier-unit-tests-trivy-scan-image.yaml` | 7 | build:build, linting:prettier, unit-tests:unit, sca:tests, publish:trivy, :scan, :image |
| `react-none-eslint-unit-tests-all-all.yaml` | 5 | linting:eslint, unit-tests:unit, sca:tests, publish:all, :all |
| `react-none-eslint-unit-tests-all-build-image.yaml` | 6 | linting:eslint, unit-tests:unit, sca:tests, publish:all, :build, :image |
| `react-none-eslint-unit-tests-all-push-acr.yaml` | 6 | linting:eslint, unit-tests:unit, sca:tests, publish:all, :push, :acr |
| `react-none-eslint-unit-tests-all-scan-image.yaml` | 6 | linting:eslint, unit-tests:unit, sca:tests, publish:all, :scan, :image |
| `react-none-eslint-unit-tests-none-build-image.yaml` | 5 | linting:eslint, unit-tests:unit, sca:tests, :build, :image |
| `react-none-eslint-unit-tests-none-push-acr.yaml` | 5 | linting:eslint, unit-tests:unit, sca:tests, :push, :acr |
| `react-none-eslint-unit-tests-none-scan-image.yaml` | 5 | linting:eslint, unit-tests:unit, sca:tests, :scan, :image |
| `react-none-eslint-unit-tests-sonarqube-all.yaml` | 5 | linting:eslint, unit-tests:unit, sca:tests, publish:sonarqube, :all |
| `react-none-eslint-unit-tests-sonarqube-build-image.yaml` | 6 | linting:eslint, unit-tests:unit, sca:tests, publish:sonarqube, :build, :image |
| `react-none-eslint-unit-tests-sonarqube-push-acr.yaml` | 6 | linting:eslint, unit-tests:unit, sca:tests, publish:sonarqube, :push, :acr |
| `react-none-eslint-unit-tests-sonarqube-scan-image.yaml` | 6 | linting:eslint, unit-tests:unit, sca:tests, publish:sonarqube, :scan, :image |
| `react-none-eslint-unit-tests-trivy-all.yaml` | 5 | linting:eslint, unit-tests:unit, sca:tests, publish:trivy, :all |
| `react-none-eslint-unit-tests-trivy-build-image.yaml` | 6 | linting:eslint, unit-tests:unit, sca:tests, publish:trivy, :build, :image |
| `react-none-eslint-unit-tests-trivy-push-acr.yaml` | 6 | linting:eslint, unit-tests:unit, sca:tests, publish:trivy, :push, :acr |
| `react-none-eslint-unit-tests-trivy-scan-image.yaml` | 6 | linting:eslint, unit-tests:unit, sca:tests, publish:trivy, :scan, :image |
| `react-none-linting-unit-tests-all-all.yaml` | 5 | linting:linting, unit-tests:unit, sca:tests, publish:all, :all |
| `react-none-linting-unit-tests-all-build-image.yaml` | 6 | linting:linting, unit-tests:unit, sca:tests, publish:all, :build, :image |
| `react-none-linting-unit-tests-all-push-acr.yaml` | 6 | linting:linting, unit-tests:unit, sca:tests, publish:all, :push, :acr |
| `react-none-linting-unit-tests-all-scan-image.yaml` | 6 | linting:linting, unit-tests:unit, sca:tests, publish:all, :scan, :image |
| `react-none-linting-unit-tests-none-build-image.yaml` | 5 | linting:linting, unit-tests:unit, sca:tests, :build, :image |
| `react-none-linting-unit-tests-none-push-acr.yaml` | 5 | linting:linting, unit-tests:unit, sca:tests, :push, :acr |
| `react-none-linting-unit-tests-none-scan-image.yaml` | 5 | linting:linting, unit-tests:unit, sca:tests, :scan, :image |
| `react-none-linting-unit-tests-sonarqube-all.yaml` | 5 | linting:linting, unit-tests:unit, sca:tests, publish:sonarqube, :all |
| `react-none-linting-unit-tests-sonarqube-build-image.yaml` | 6 | linting:linting, unit-tests:unit, sca:tests, publish:sonarqube, :build, :image |
| `react-none-linting-unit-tests-sonarqube-push-acr.yaml` | 6 | linting:linting, unit-tests:unit, sca:tests, publish:sonarqube, :push, :acr |
| `react-none-linting-unit-tests-sonarqube-scan-image.yaml` | 6 | linting:linting, unit-tests:unit, sca:tests, publish:sonarqube, :scan, :image |
| `react-none-linting-unit-tests-trivy-all.yaml` | 5 | linting:linting, unit-tests:unit, sca:tests, publish:trivy, :all |
| `react-none-linting-unit-tests-trivy-build-image.yaml` | 6 | linting:linting, unit-tests:unit, sca:tests, publish:trivy, :build, :image |
| `react-none-linting-unit-tests-trivy-push-acr.yaml` | 6 | linting:linting, unit-tests:unit, sca:tests, publish:trivy, :push, :acr |
| `react-none-linting-unit-tests-trivy-scan-image.yaml` | 6 | linting:linting, unit-tests:unit, sca:tests, publish:trivy, :scan, :image |
| `react-none-none-unit-tests-all-build-image.yaml` | 5 | unit-tests:unit, sca:tests, publish:all, :build, :image |
| `react-none-none-unit-tests-all-push-acr.yaml` | 5 | unit-tests:unit, sca:tests, publish:all, :push, :acr |
| `react-none-none-unit-tests-all-scan-image.yaml` | 5 | unit-tests:unit, sca:tests, publish:all, :scan, :image |
| `react-none-none-unit-tests-sonarqube-build-image.yaml` | 5 | unit-tests:unit, sca:tests, publish:sonarqube, :build, :image |
| `react-none-none-unit-tests-sonarqube-push-acr.yaml` | 5 | unit-tests:unit, sca:tests, publish:sonarqube, :push, :acr |
| `react-none-none-unit-tests-sonarqube-scan-image.yaml` | 5 | unit-tests:unit, sca:tests, publish:sonarqube, :scan, :image |
| `react-none-none-unit-tests-trivy-build-image.yaml` | 5 | unit-tests:unit, sca:tests, publish:trivy, :build, :image |
| `react-none-none-unit-tests-trivy-push-acr.yaml` | 5 | unit-tests:unit, sca:tests, publish:trivy, :push, :acr |
| `react-none-none-unit-tests-trivy-scan-image.yaml` | 5 | unit-tests:unit, sca:tests, publish:trivy, :scan, :image |
| `react-none-prettier-unit-tests-all-all.yaml` | 5 | linting:prettier, unit-tests:unit, sca:tests, publish:all, :all |
| `react-none-prettier-unit-tests-all-build-image.yaml` | 6 | linting:prettier, unit-tests:unit, sca:tests, publish:all, :build, :image |
| `react-none-prettier-unit-tests-all-push-acr.yaml` | 6 | linting:prettier, unit-tests:unit, sca:tests, publish:all, :push, :acr |
| `react-none-prettier-unit-tests-all-scan-image.yaml` | 6 | linting:prettier, unit-tests:unit, sca:tests, publish:all, :scan, :image |
| `react-none-prettier-unit-tests-none-build-image.yaml` | 5 | linting:prettier, unit-tests:unit, sca:tests, :build, :image |
| `react-none-prettier-unit-tests-none-push-acr.yaml` | 5 | linting:prettier, unit-tests:unit, sca:tests, :push, :acr |
| `react-none-prettier-unit-tests-none-scan-image.yaml` | 5 | linting:prettier, unit-tests:unit, sca:tests, :scan, :image |
| `react-none-prettier-unit-tests-sonarqube-all.yaml` | 5 | linting:prettier, unit-tests:unit, sca:tests, publish:sonarqube, :all |
| `react-none-prettier-unit-tests-sonarqube-build-image.yaml` | 6 | linting:prettier, unit-tests:unit, sca:tests, publish:sonarqube, :build, :image |
| `react-none-prettier-unit-tests-sonarqube-push-acr.yaml` | 6 | linting:prettier, unit-tests:unit, sca:tests, publish:sonarqube, :push, :acr |
| `react-none-prettier-unit-tests-sonarqube-scan-image.yaml` | 6 | linting:prettier, unit-tests:unit, sca:tests, publish:sonarqube, :scan, :image |
| `react-none-prettier-unit-tests-trivy-all.yaml` | 5 | linting:prettier, unit-tests:unit, sca:tests, publish:trivy, :all |
| `react-none-prettier-unit-tests-trivy-build-image.yaml` | 6 | linting:prettier, unit-tests:unit, sca:tests, publish:trivy, :build, :image |
| `react-none-prettier-unit-tests-trivy-push-acr.yaml` | 6 | linting:prettier, unit-tests:unit, sca:tests, publish:trivy, :push, :acr |
| `react-none-prettier-unit-tests-trivy-scan-image.yaml` | 6 | linting:prettier, unit-tests:unit, sca:tests, publish:trivy, :scan, :image |

---

## Usage Example

```yaml
# File: azure-pipelines.yml

extends:
  template: profiles/react/react-build-eslint-none-all-all.yaml@templates
  parameters:
    applicationFolder: 'src/MyApp'
    nodeVersion: '20.x'
    # Add more parameters as needed
```

---

## Profile Naming

```
react-<build>-<linting>-<unit-tests>-<sca>-<publish>.yaml
```

**Stage Options**:

- **linting**: `linting` (all), `eslint`, `prettier`, `stylelint`, `none`
- **sca**: `sonarqube`, `trivy`, `all`, `none`
- **publish**: `all`, `build-image`, `scan-image`, `push-acr`, `simple`, `none`

---

## Quick Selection

| Use Case | Recommended Profile |
|----------|-------------------|
| PR Validation | `react-build-linting-none-none-none.yaml` |
| Feature Branch | `react-build-linting-unit-tests-none-none.yaml` |
| Main Branch | `react-build-linting-unit-tests-sonarqube-none.yaml` |
| Production | `react-build-linting-unit-tests-all-all.yaml` |

---

For detailed parameter documentation, see the main README: `../README.md`
