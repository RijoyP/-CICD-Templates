# Azure DevOps Pipeline Profiles

> Auto-generated pipeline profiles with intelligent categorization and visual indicators

**Generated:** `2025-10-09 10:16:45`  
**Total Profiles:** **192**  
**App Types:** `dotnet, react`

---

## Quick Stats

| Metric | Value |
|--------|-------|
| [BASIC] Basic Profiles | **56** |
| [STANDARD] Standard Profiles | **48** |
| [ADVANCED] Advanced Profiles | **46** |
| [COMPLETE] Complete Profiles | **42** |
| **Total** | **192** |

---

## Profile Categories

### Legend
- **[ ]** = Stage disabled
- **[X]** = Stage enabled (main template)
- **[V]** = Job variant (e.g., sonarqube, trivy)
- **[A]** = All jobs (parallel execution)

---
## [BASIC] Basic Profiles

> Build only or minimal stages (1-2 enabled)

**Count:** 56 profiles

<details>
<summary> Click to view all basic profiles</summary>

### `dotnet`  (28 profiles)

#### `dotnet-none-none-none-dependency-stage.yaml`  

```text
[ ] -> [ ] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-dependency,%20stage-brightgreen)  

#### `dotnet-none-none-none-none-none.yaml`  

```text
[ ] -> [ ] -> [ ] -> [ ] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-0-blue>) 
#### `dotnet-none-none-none-none-stage.yaml`  

```text
[ ] -> [ ] -> [ ] -> [ ] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-1-blue>) ![Enabled](https://img.shields.io/badge/enabled-stage-brightgreen)  

#### `dotnet-none-none-none-dependency-none.yaml`  

```text
[ ] -> [ ] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-1-blue>) ![Enabled](https://img.shields.io/badge/enabled-dependency-brightgreen)  

#### `dotnet-none-linting-none-trivy-none.yaml`  

```text
[ ] -> [X] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20trivy-brightgreen)  

#### `dotnet-none-none-none-all-none.yaml`  

```text
[ ] -> [ ] -> [ ] -> [A] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-1-blue>) ![Enabled](https://img.shields.io/badge/enabled-all-brightgreen)  

#### `dotnet-none-none-none-all-stage.yaml`  

```text
[ ] -> [ ] -> [ ] -> [A] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-all,%20stage-brightgreen)  

#### `dotnet-none-none-none-trivy-none.yaml`  

```text
[ ] -> [ ] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-1-blue>) ![Enabled](https://img.shields.io/badge/enabled-trivy-brightgreen)  

#### `dotnet-none-none-none-trivy-stage.yaml`  

```text
[ ] -> [ ] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-trivy,%20stage-brightgreen)  

#### `dotnet-none-none-unit-tests-none-none.yaml`  

```text
[ ] -> [ ] -> [V] -> [V] -> [ ] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-unit,%20tests-brightgreen)  

#### `dotnet-none-none-none-stage-stage.yaml`  

```text
[ ] -> [ ] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-stage,%20stage-brightgreen)  

#### `dotnet-none-none-none-sonarqube-none.yaml`  

```text
[ ] -> [ ] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-1-blue>) ![Enabled](https://img.shields.io/badge/enabled-sonarqube-brightgreen)  

#### `dotnet-none-none-none-sonarqube-stage.yaml`  

```text
[ ] -> [ ] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-sonarqube,%20stage-brightgreen)  

#### `dotnet-none-none-none-stage-none.yaml`  

```text
[ ] -> [ ] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-1-blue>) ![Enabled](https://img.shields.io/badge/enabled-stage-brightgreen)  

#### `dotnet-build-none-none-none-stage.yaml`  

```text
[X] -> [ ] -> [ ] -> [ ] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-build,%20stage-brightgreen)  

#### `dotnet-build-none-none-sonarqube-none.yaml`  

```text
[X] -> [ ] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-build,%20sonarqube-brightgreen)  

#### `dotnet-build-none-none-stage-none.yaml`  

```text
[X] -> [ ] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-build,%20stage-brightgreen)  

#### `dotnet-build-none-none-none-none.yaml`  

```text
[X] -> [ ] -> [ ] -> [ ] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-1-blue>) ![Enabled](https://img.shields.io/badge/enabled-build-brightgreen)  

#### `dotnet-build-linting-none-none-none.yaml`  

```text
[X] -> [X] -> [ ] -> [ ] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting-brightgreen)  

#### `dotnet-build-none-none-all-none.yaml`  

```text
[X] -> [ ] -> [ ] -> [A] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-build,%20all-brightgreen)  

#### `dotnet-build-none-none-dependency-none.yaml`  

```text
[X] -> [ ] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-build,%20dependency-brightgreen)  

#### `dotnet-none-linting-none-none-stage.yaml`  

```text
[ ] -> [X] -> [ ] -> [ ] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20stage-brightgreen)  

#### `dotnet-none-linting-none-sonarqube-none.yaml`  

```text
[ ] -> [X] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20sonarqube-brightgreen)  

#### `dotnet-none-linting-none-stage-none.yaml`  

```text
[ ] -> [X] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20stage-brightgreen)  

#### `dotnet-none-linting-none-none-none.yaml`  

```text
[ ] -> [X] -> [ ] -> [ ] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-1-blue>) ![Enabled](https://img.shields.io/badge/enabled-linting-brightgreen)  

#### `dotnet-build-none-none-trivy-none.yaml`  

```text
[X] -> [ ] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-build,%20trivy-brightgreen)  

#### `dotnet-none-linting-none-all-none.yaml`  

```text
[ ] -> [X] -> [ ] -> [A] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20all-brightgreen)  

#### `dotnet-none-linting-none-dependency-none.yaml`  

```text
[ ] -> [X] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20dependency-brightgreen)  

---

### `react`  (28 profiles)

#### `react-none-none-none-dependency-stage.yaml`  

```text
[ ] -> [ ] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-dependency,%20stage-brightgreen)  

#### `react-none-none-none-none-none.yaml`  

```text
[ ] -> [ ] -> [ ] -> [ ] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-0-blue>) 
#### `react-none-none-none-none-stage.yaml`  

```text
[ ] -> [ ] -> [ ] -> [ ] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-1-blue>) ![Enabled](https://img.shields.io/badge/enabled-stage-brightgreen)  

#### `react-none-none-none-dependency-none.yaml`  

```text
[ ] -> [ ] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-1-blue>) ![Enabled](https://img.shields.io/badge/enabled-dependency-brightgreen)  

#### `react-none-linting-none-trivy-none.yaml`  

```text
[ ] -> [X] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20trivy-brightgreen)  

#### `react-none-none-none-all-none.yaml`  

```text
[ ] -> [ ] -> [ ] -> [A] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-1-blue>) ![Enabled](https://img.shields.io/badge/enabled-all-brightgreen)  

#### `react-none-none-none-all-stage.yaml`  

```text
[ ] -> [ ] -> [ ] -> [A] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-all,%20stage-brightgreen)  

#### `react-none-none-none-trivy-none.yaml`  

```text
[ ] -> [ ] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-1-blue>) ![Enabled](https://img.shields.io/badge/enabled-trivy-brightgreen)  

#### `react-none-none-none-trivy-stage.yaml`  

```text
[ ] -> [ ] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-trivy,%20stage-brightgreen)  

#### `react-none-none-unit-tests-none-none.yaml`  

```text
[ ] -> [ ] -> [V] -> [V] -> [ ] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-unit,%20tests-brightgreen)  

#### `react-none-none-none-stage-stage.yaml`  

```text
[ ] -> [ ] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-stage,%20stage-brightgreen)  

#### `react-none-none-none-sonarqube-none.yaml`  

```text
[ ] -> [ ] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-1-blue>) ![Enabled](https://img.shields.io/badge/enabled-sonarqube-brightgreen)  

#### `react-none-none-none-sonarqube-stage.yaml`  

```text
[ ] -> [ ] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-sonarqube,%20stage-brightgreen)  

#### `react-none-none-none-stage-none.yaml`  

```text
[ ] -> [ ] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-1-blue>) ![Enabled](https://img.shields.io/badge/enabled-stage-brightgreen)  

#### `react-build-none-none-none-stage.yaml`  

```text
[X] -> [ ] -> [ ] -> [ ] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-build,%20stage-brightgreen)  

#### `react-build-none-none-sonarqube-none.yaml`  

```text
[X] -> [ ] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-build,%20sonarqube-brightgreen)  

#### `react-build-none-none-stage-none.yaml`  

```text
[X] -> [ ] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-build,%20stage-brightgreen)  

#### `react-build-none-none-none-none.yaml`  

```text
[X] -> [ ] -> [ ] -> [ ] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-1-blue>) ![Enabled](https://img.shields.io/badge/enabled-build-brightgreen)  

#### `react-build-linting-none-none-none.yaml`  

```text
[X] -> [X] -> [ ] -> [ ] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting-brightgreen)  

#### `react-build-none-none-all-none.yaml`  

```text
[X] -> [ ] -> [ ] -> [A] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-build,%20all-brightgreen)  

#### `react-build-none-none-dependency-none.yaml`  

```text
[X] -> [ ] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-build,%20dependency-brightgreen)  

#### `react-none-linting-none-none-stage.yaml`  

```text
[ ] -> [X] -> [ ] -> [ ] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20stage-brightgreen)  

#### `react-none-linting-none-sonarqube-none.yaml`  

```text
[ ] -> [X] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20sonarqube-brightgreen)  

#### `react-none-linting-none-stage-none.yaml`  

```text
[ ] -> [X] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20stage-brightgreen)  

#### `react-none-linting-none-none-none.yaml`  

```text
[ ] -> [X] -> [ ] -> [ ] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-1-blue>) ![Enabled](https://img.shields.io/badge/enabled-linting-brightgreen)  

#### `react-build-none-none-trivy-none.yaml`  

```text
[X] -> [ ] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-build,%20trivy-brightgreen)  

#### `react-none-linting-none-all-none.yaml`  

```text
[ ] -> [X] -> [ ] -> [A] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20all-brightgreen)  

#### `react-none-linting-none-dependency-none.yaml`  

```text
[ ] -> [X] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-2-blue>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20dependency-brightgreen)  

---

</details>

## [STANDARD] Standard Profiles

> Build + Linting + Tests (3 enabled)

**Count:** 48 profiles

<details>
<summary> Click to view all standard profiles</summary>

### `dotnet`  (24 profiles)

#### `dotnet-none-linting-none-stage-stage.yaml`  

```text
[ ] -> [X] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20stage,%20stage-brightgreen)  

#### `dotnet-none-linting-none-trivy-stage.yaml`  

```text
[ ] -> [X] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20trivy,%20stage-brightgreen)  

#### `dotnet-none-linting-unit-tests-none-none.yaml`  

```text
[ ] -> [X] -> [V] -> [V] -> [ ] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20unit,%20tests-brightgreen)  

#### `dotnet-none-linting-none-all-stage.yaml`  

```text
[ ] -> [X] -> [ ] -> [A] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20all,%20stage-brightgreen)  

#### `dotnet-none-linting-none-dependency-stage.yaml`  

```text
[ ] -> [X] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20dependency,%20stage-brightgreen)  

#### `dotnet-none-linting-none-sonarqube-stage.yaml`  

```text
[ ] -> [X] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20sonarqube,%20stage-brightgreen)  

#### `dotnet-none-none-unit-tests-sonarqube-none.yaml`  

```text
[ ] -> [ ] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-unit,%20tests,%20sonarqube-brightgreen)  

#### `dotnet-none-none-unit-tests-stage-none.yaml`  

```text
[ ] -> [ ] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-unit,%20tests,%20stage-brightgreen)  

#### `dotnet-none-none-unit-tests-trivy-none.yaml`  

```text
[ ] -> [ ] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-unit,%20tests,%20trivy-brightgreen)  

#### `dotnet-none-none-unit-tests-all-none.yaml`  

```text
[ ] -> [ ] -> [V] -> [V] -> [A] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-unit,%20tests,%20all-brightgreen)  

#### `dotnet-none-none-unit-tests-dependency-none.yaml`  

```text
[ ] -> [ ] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-unit,%20tests,%20dependency-brightgreen)  

#### `dotnet-none-none-unit-tests-none-stage.yaml`  

```text
[ ] -> [ ] -> [V] -> [V] -> [ ] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-unit,%20tests,%20stage-brightgreen)  

#### `dotnet-build-linting-none-sonarqube-none.yaml`  

```text
[X] -> [X] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20sonarqube-brightgreen)  

#### `dotnet-build-linting-none-stage-none.yaml`  

```text
[X] -> [X] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20stage-brightgreen)  

#### `dotnet-build-linting-none-trivy-none.yaml`  

```text
[X] -> [X] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20trivy-brightgreen)  

#### `dotnet-build-linting-none-all-none.yaml`  

```text
[X] -> [X] -> [ ] -> [A] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20all-brightgreen)  

#### `dotnet-build-linting-none-dependency-none.yaml`  

```text
[X] -> [X] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20dependency-brightgreen)  

#### `dotnet-build-linting-none-none-stage.yaml`  

```text
[X] -> [X] -> [ ] -> [ ] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20stage-brightgreen)  

#### `dotnet-build-none-none-stage-stage.yaml`  

```text
[X] -> [ ] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-build,%20stage,%20stage-brightgreen)  

#### `dotnet-build-none-none-trivy-stage.yaml`  

```text
[X] -> [ ] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-build,%20trivy,%20stage-brightgreen)  

#### `dotnet-build-none-unit-tests-none-none.yaml`  

```text
[X] -> [ ] -> [V] -> [V] -> [ ] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-build,%20unit,%20tests-brightgreen)  

#### `dotnet-build-none-none-all-stage.yaml`  

```text
[X] -> [ ] -> [ ] -> [A] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-build,%20all,%20stage-brightgreen)  

#### `dotnet-build-none-none-dependency-stage.yaml`  

```text
[X] -> [ ] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-build,%20dependency,%20stage-brightgreen)  

#### `dotnet-build-none-none-sonarqube-stage.yaml`  

```text
[X] -> [ ] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-build,%20sonarqube,%20stage-brightgreen)  

---

### `react`  (24 profiles)

#### `react-none-linting-none-stage-stage.yaml`  

```text
[ ] -> [X] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20stage,%20stage-brightgreen)  

#### `react-none-linting-none-trivy-stage.yaml`  

```text
[ ] -> [X] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20trivy,%20stage-brightgreen)  

#### `react-none-linting-unit-tests-none-none.yaml`  

```text
[ ] -> [X] -> [V] -> [V] -> [ ] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20unit,%20tests-brightgreen)  

#### `react-none-linting-none-all-stage.yaml`  

```text
[ ] -> [X] -> [ ] -> [A] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20all,%20stage-brightgreen)  

#### `react-none-linting-none-dependency-stage.yaml`  

```text
[ ] -> [X] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20dependency,%20stage-brightgreen)  

#### `react-none-linting-none-sonarqube-stage.yaml`  

```text
[ ] -> [X] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20sonarqube,%20stage-brightgreen)  

#### `react-none-none-unit-tests-sonarqube-none.yaml`  

```text
[ ] -> [ ] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-unit,%20tests,%20sonarqube-brightgreen)  

#### `react-none-none-unit-tests-stage-none.yaml`  

```text
[ ] -> [ ] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-unit,%20tests,%20stage-brightgreen)  

#### `react-none-none-unit-tests-trivy-none.yaml`  

```text
[ ] -> [ ] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-unit,%20tests,%20trivy-brightgreen)  

#### `react-none-none-unit-tests-all-none.yaml`  

```text
[ ] -> [ ] -> [V] -> [V] -> [A] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-unit,%20tests,%20all-brightgreen)  

#### `react-none-none-unit-tests-dependency-none.yaml`  

```text
[ ] -> [ ] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-unit,%20tests,%20dependency-brightgreen)  

#### `react-none-none-unit-tests-none-stage.yaml`  

```text
[ ] -> [ ] -> [V] -> [V] -> [ ] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-unit,%20tests,%20stage-brightgreen)  

#### `react-build-linting-none-sonarqube-none.yaml`  

```text
[X] -> [X] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20sonarqube-brightgreen)  

#### `react-build-linting-none-stage-none.yaml`  

```text
[X] -> [X] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20stage-brightgreen)  

#### `react-build-linting-none-trivy-none.yaml`  

```text
[X] -> [X] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20trivy-brightgreen)  

#### `react-build-linting-none-all-none.yaml`  

```text
[X] -> [X] -> [ ] -> [A] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20all-brightgreen)  

#### `react-build-linting-none-dependency-none.yaml`  

```text
[X] -> [X] -> [ ] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20dependency-brightgreen)  

#### `react-build-linting-none-none-stage.yaml`  

```text
[X] -> [X] -> [ ] -> [ ] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20stage-brightgreen)  

#### `react-build-none-none-stage-stage.yaml`  

```text
[X] -> [ ] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-build,%20stage,%20stage-brightgreen)  

#### `react-build-none-none-trivy-stage.yaml`  

```text
[X] -> [ ] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-build,%20trivy,%20stage-brightgreen)  

#### `react-build-none-unit-tests-none-none.yaml`  

```text
[X] -> [ ] -> [V] -> [V] -> [ ] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-build,%20unit,%20tests-brightgreen)  

#### `react-build-none-none-all-stage.yaml`  

```text
[X] -> [ ] -> [ ] -> [A] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-build,%20all,%20stage-brightgreen)  

#### `react-build-none-none-dependency-stage.yaml`  

```text
[X] -> [ ] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-build,%20dependency,%20stage-brightgreen)  

#### `react-build-none-none-sonarqube-stage.yaml`  

```text
[X] -> [ ] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-3-green>) ![Enabled](https://img.shields.io/badge/enabled-build,%20sonarqube,%20stage-brightgreen)  

---

</details>

## [ADVANCED] Advanced Profiles

> Includes SCA analysis (4 enabled)

**Count:** 46 profiles

<details>
<summary> Click to view all advanced profiles</summary>

### `dotnet`  (23 profiles)

#### `dotnet-none-linting-unit-tests-sonarqube-none.yaml`  

```text
[ ] -> [X] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20unit,%20tests,%20sonarqube-brightgreen)  

#### `dotnet-none-linting-unit-tests-stage-none.yaml`  

```text
[ ] -> [X] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20unit,%20tests,%20stage-brightgreen)  

#### `dotnet-none-linting-unit-tests-none-stage.yaml`  

```text
[ ] -> [X] -> [V] -> [V] -> [ ] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20unit,%20tests,%20stage-brightgreen)  

#### `dotnet-none-linting-unit-tests-all-none.yaml`  

```text
[ ] -> [X] -> [V] -> [V] -> [A] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20unit,%20tests,%20all-brightgreen)  

#### `dotnet-none-linting-unit-tests-dependency-none.yaml`  

```text
[ ] -> [X] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20unit,%20tests,%20dependency-brightgreen)  

#### `dotnet-none-linting-unit-tests-trivy-none.yaml`  

```text
[ ] -> [X] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20unit,%20tests,%20trivy-brightgreen)  

#### `dotnet-none-none-unit-tests-stage-stage.yaml`  

```text
[ ] -> [ ] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-unit,%20tests,%20stage,%20stage-brightgreen)  

#### `dotnet-none-none-unit-tests-trivy-stage.yaml`  

```text
[ ] -> [ ] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-unit,%20tests,%20trivy,%20stage-brightgreen)  

#### `dotnet-none-none-unit-tests-sonarqube-stage.yaml`  

```text
[ ] -> [ ] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-unit,%20tests,%20sonarqube,%20stage-brightgreen)  

#### `dotnet-none-none-unit-tests-all-stage.yaml`  

```text
[ ] -> [ ] -> [V] -> [V] -> [A] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-unit,%20tests,%20all,%20stage-brightgreen)  

#### `dotnet-none-none-unit-tests-dependency-stage.yaml`  

```text
[ ] -> [ ] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-unit,%20tests,%20dependency,%20stage-brightgreen)  

#### `dotnet-build-none-unit-tests-trivy-none.yaml`  

```text
[X] -> [ ] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-build,%20unit,%20tests,%20trivy-brightgreen)  

#### `dotnet-build-linting-none-stage-stage.yaml`  

```text
[X] -> [X] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20stage,%20stage-brightgreen)  

#### `dotnet-build-linting-none-trivy-stage.yaml`  

```text
[X] -> [X] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20trivy,%20stage-brightgreen)  

#### `dotnet-build-linting-none-sonarqube-stage.yaml`  

```text
[X] -> [X] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20sonarqube,%20stage-brightgreen)  

#### `dotnet-build-linting-none-all-stage.yaml`  

```text
[X] -> [X] -> [ ] -> [A] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20all,%20stage-brightgreen)  

#### `dotnet-build-linting-none-dependency-stage.yaml`  

```text
[X] -> [X] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20dependency,%20stage-brightgreen)  

#### `dotnet-build-linting-unit-tests-none-none.yaml`  

```text
[X] -> [X] -> [V] -> [V] -> [ ] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20unit,%20tests-brightgreen)  

#### `dotnet-build-none-unit-tests-sonarqube-none.yaml`  

```text
[X] -> [ ] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-build,%20unit,%20tests,%20sonarqube-brightgreen)  

#### `dotnet-build-none-unit-tests-stage-none.yaml`  

```text
[X] -> [ ] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-build,%20unit,%20tests,%20stage-brightgreen)  

#### `dotnet-build-none-unit-tests-none-stage.yaml`  

```text
[X] -> [ ] -> [V] -> [V] -> [ ] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-build,%20unit,%20tests,%20stage-brightgreen)  

#### `dotnet-build-none-unit-tests-all-none.yaml`  

```text
[X] -> [ ] -> [V] -> [V] -> [A] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-build,%20unit,%20tests,%20all-brightgreen)  

#### `dotnet-build-none-unit-tests-dependency-none.yaml`  

```text
[X] -> [ ] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-build,%20unit,%20tests,%20dependency-brightgreen)  

---

### `react`  (23 profiles)

#### `react-none-linting-unit-tests-sonarqube-none.yaml`  

```text
[ ] -> [X] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20unit,%20tests,%20sonarqube-brightgreen)  

#### `react-none-linting-unit-tests-stage-none.yaml`  

```text
[ ] -> [X] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20unit,%20tests,%20stage-brightgreen)  

#### `react-none-linting-unit-tests-none-stage.yaml`  

```text
[ ] -> [X] -> [V] -> [V] -> [ ] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20unit,%20tests,%20stage-brightgreen)  

#### `react-none-linting-unit-tests-all-none.yaml`  

```text
[ ] -> [X] -> [V] -> [V] -> [A] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20unit,%20tests,%20all-brightgreen)  

#### `react-none-linting-unit-tests-dependency-none.yaml`  

```text
[ ] -> [X] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20unit,%20tests,%20dependency-brightgreen)  

#### `react-none-linting-unit-tests-trivy-none.yaml`  

```text
[ ] -> [X] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20unit,%20tests,%20trivy-brightgreen)  

#### `react-none-none-unit-tests-stage-stage.yaml`  

```text
[ ] -> [ ] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-unit,%20tests,%20stage,%20stage-brightgreen)  

#### `react-none-none-unit-tests-trivy-stage.yaml`  

```text
[ ] -> [ ] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-unit,%20tests,%20trivy,%20stage-brightgreen)  

#### `react-none-none-unit-tests-sonarqube-stage.yaml`  

```text
[ ] -> [ ] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-unit,%20tests,%20sonarqube,%20stage-brightgreen)  

#### `react-none-none-unit-tests-all-stage.yaml`  

```text
[ ] -> [ ] -> [V] -> [V] -> [A] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-unit,%20tests,%20all,%20stage-brightgreen)  

#### `react-none-none-unit-tests-dependency-stage.yaml`  

```text
[ ] -> [ ] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-unit,%20tests,%20dependency,%20stage-brightgreen)  

#### `react-build-none-unit-tests-trivy-none.yaml`  

```text
[X] -> [ ] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-build,%20unit,%20tests,%20trivy-brightgreen)  

#### `react-build-linting-none-stage-stage.yaml`  

```text
[X] -> [X] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20stage,%20stage-brightgreen)  

#### `react-build-linting-none-trivy-stage.yaml`  

```text
[X] -> [X] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20trivy,%20stage-brightgreen)  

#### `react-build-linting-none-sonarqube-stage.yaml`  

```text
[X] -> [X] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20sonarqube,%20stage-brightgreen)  

#### `react-build-linting-none-all-stage.yaml`  

```text
[X] -> [X] -> [ ] -> [A] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20all,%20stage-brightgreen)  

#### `react-build-linting-none-dependency-stage.yaml`  

```text
[X] -> [X] -> [ ] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20dependency,%20stage-brightgreen)  

#### `react-build-linting-unit-tests-none-none.yaml`  

```text
[X] -> [X] -> [V] -> [V] -> [ ] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20unit,%20tests-brightgreen)  

#### `react-build-none-unit-tests-sonarqube-none.yaml`  

```text
[X] -> [ ] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-build,%20unit,%20tests,%20sonarqube-brightgreen)  

#### `react-build-none-unit-tests-stage-none.yaml`  

```text
[X] -> [ ] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-build,%20unit,%20tests,%20stage-brightgreen)  

#### `react-build-none-unit-tests-none-stage.yaml`  

```text
[X] -> [ ] -> [V] -> [V] -> [ ] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-build,%20unit,%20tests,%20stage-brightgreen)  

#### `react-build-none-unit-tests-all-none.yaml`  

```text
[X] -> [ ] -> [V] -> [V] -> [A] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-build,%20unit,%20tests,%20all-brightgreen)  

#### `react-build-none-unit-tests-dependency-none.yaml`  

```text
[X] -> [ ] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-4-yellow>) ![Enabled](https://img.shields.io/badge/enabled-build,%20unit,%20tests,%20dependency-brightgreen)  

---

</details>

## [COMPLETE] Complete Profiles

> Full pipeline with all stages (5 enabled)

**Count:** 42 profiles

<details>
<summary> Click to view all complete profiles</summary>

### `dotnet`  (21 profiles)

#### `dotnet-build-none-unit-tests-stage-stage.yaml`  

```text
[X] -> [ ] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20unit,%20tests,%20stage,%20stage-brightgreen)  

#### `dotnet-build-none-unit-tests-trivy-stage.yaml`  

```text
[X] -> [ ] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20unit,%20tests,%20trivy,%20stage-brightgreen)  

#### `dotnet-build-none-unit-tests-sonarqube-stage.yaml`  

```text
[X] -> [ ] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20unit,%20tests,%20sonarqube,%20stage-brightgreen)  

#### `dotnet-build-none-unit-tests-all-stage.yaml`  

```text
[X] -> [ ] -> [V] -> [V] -> [A] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20unit,%20tests,%20all,%20stage-brightgreen)  

#### `dotnet-build-none-unit-tests-dependency-stage.yaml`  

```text
[X] -> [ ] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20unit,%20tests,%20dependency,%20stage-brightgreen)  

#### `dotnet-none-linting-unit-tests-stage-stage.yaml`  

```text
[ ] -> [X] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20unit,%20tests,%20stage,%20stage-brightgreen)  

#### `dotnet-none-linting-unit-tests-trivy-stage.yaml`  

```text
[ ] -> [X] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20unit,%20tests,%20trivy,%20stage-brightgreen)  

#### `dotnet-none-linting-unit-tests-sonarqube-stage.yaml`  

```text
[ ] -> [X] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20unit,%20tests,%20sonarqube,%20stage-brightgreen)  

#### `dotnet-none-linting-unit-tests-all-stage.yaml`  

```text
[ ] -> [X] -> [V] -> [V] -> [A] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20unit,%20tests,%20all,%20stage-brightgreen)  

#### `dotnet-none-linting-unit-tests-dependency-stage.yaml`  

```text
[ ] -> [X] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20unit,%20tests,%20dependency,%20stage-brightgreen)  

#### `dotnet-build-linting-unit-tests-trivy-stage.yaml`  

```text
[X] -> [X] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-6-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20unit,%20tests,%20trivy,%20stage-brightgreen)  

#### `dotnet-build-linting-unit-tests-dependency-stage.yaml`  

```text
[X] -> [X] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-6-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20unit,%20tests,%20dependency,%20stage-brightgreen)  

#### `dotnet-build-linting-unit-tests-none-stage.yaml`  

```text
[X] -> [X] -> [V] -> [V] -> [ ] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20unit,%20tests,%20stage-brightgreen)  

#### `dotnet-build-linting-unit-tests-dependency-none.yaml`  

```text
[X] -> [X] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20unit,%20tests,%20dependency-brightgreen)  

#### `dotnet-build-linting-unit-tests-all-none.yaml`  

```text
[X] -> [X] -> [V] -> [V] -> [A] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20unit,%20tests,%20all-brightgreen)  

#### `dotnet-build-linting-unit-tests-all-stage.yaml`  

```text
[X] -> [X] -> [V] -> [V] -> [A] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-6-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20unit,%20tests,%20all,%20stage-brightgreen)  

#### `dotnet-build-linting-unit-tests-stage-stage.yaml`  

```text
[X] -> [X] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-6-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20unit,%20tests,%20stage,%20stage-brightgreen)  

#### `dotnet-build-linting-unit-tests-trivy-none.yaml`  

```text
[X] -> [X] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20unit,%20tests,%20trivy-brightgreen)  

#### `dotnet-build-linting-unit-tests-stage-none.yaml`  

```text
[X] -> [X] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20unit,%20tests,%20stage-brightgreen)  

#### `dotnet-build-linting-unit-tests-sonarqube-none.yaml`  

```text
[X] -> [X] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20unit,%20tests,%20sonarqube-brightgreen)  

#### `dotnet-build-linting-unit-tests-sonarqube-stage.yaml`  

```text
[X] -> [X] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-6-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20unit,%20tests,%20sonarqube,%20stage-brightgreen)  

---

### `react`  (21 profiles)

#### `react-build-none-unit-tests-stage-stage.yaml`  

```text
[X] -> [ ] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20unit,%20tests,%20stage,%20stage-brightgreen)  

#### `react-build-none-unit-tests-trivy-stage.yaml`  

```text
[X] -> [ ] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20unit,%20tests,%20trivy,%20stage-brightgreen)  

#### `react-build-none-unit-tests-sonarqube-stage.yaml`  

```text
[X] -> [ ] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20unit,%20tests,%20sonarqube,%20stage-brightgreen)  

#### `react-build-none-unit-tests-all-stage.yaml`  

```text
[X] -> [ ] -> [V] -> [V] -> [A] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20unit,%20tests,%20all,%20stage-brightgreen)  

#### `react-build-none-unit-tests-dependency-stage.yaml`  

```text
[X] -> [ ] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20unit,%20tests,%20dependency,%20stage-brightgreen)  

#### `react-none-linting-unit-tests-stage-stage.yaml`  

```text
[ ] -> [X] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20unit,%20tests,%20stage,%20stage-brightgreen)  

#### `react-none-linting-unit-tests-trivy-stage.yaml`  

```text
[ ] -> [X] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20unit,%20tests,%20trivy,%20stage-brightgreen)  

#### `react-none-linting-unit-tests-sonarqube-stage.yaml`  

```text
[ ] -> [X] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20unit,%20tests,%20sonarqube,%20stage-brightgreen)  

#### `react-none-linting-unit-tests-all-stage.yaml`  

```text
[ ] -> [X] -> [V] -> [V] -> [A] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20unit,%20tests,%20all,%20stage-brightgreen)  

#### `react-none-linting-unit-tests-dependency-stage.yaml`  

```text
[ ] -> [X] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-linting,%20unit,%20tests,%20dependency,%20stage-brightgreen)  

#### `react-build-linting-unit-tests-trivy-stage.yaml`  

```text
[X] -> [X] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-6-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20unit,%20tests,%20trivy,%20stage-brightgreen)  

#### `react-build-linting-unit-tests-dependency-stage.yaml`  

```text
[X] -> [X] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-6-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20unit,%20tests,%20dependency,%20stage-brightgreen)  

#### `react-build-linting-unit-tests-none-stage.yaml`  

```text
[X] -> [X] -> [V] -> [V] -> [ ] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20unit,%20tests,%20stage-brightgreen)  

#### `react-build-linting-unit-tests-dependency-none.yaml`  

```text
[X] -> [X] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20unit,%20tests,%20dependency-brightgreen)  

#### `react-build-linting-unit-tests-all-none.yaml`  

```text
[X] -> [X] -> [V] -> [V] -> [A] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20unit,%20tests,%20all-brightgreen)  

#### `react-build-linting-unit-tests-all-stage.yaml`  

```text
[X] -> [X] -> [V] -> [V] -> [A] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-6-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20unit,%20tests,%20all,%20stage-brightgreen)  

#### `react-build-linting-unit-tests-stage-stage.yaml`  

```text
[X] -> [X] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-6-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20unit,%20tests,%20stage,%20stage-brightgreen)  

#### `react-build-linting-unit-tests-trivy-none.yaml`  

```text
[X] -> [X] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20unit,%20tests,%20trivy-brightgreen)  

#### `react-build-linting-unit-tests-stage-none.yaml`  

```text
[X] -> [X] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20unit,%20tests,%20stage-brightgreen)  

#### `react-build-linting-unit-tests-sonarqube-none.yaml`  

```text
[X] -> [X] -> [V] -> [V] -> [V] -> [ ]
```  
![Stages](<https://img.shields.io/badge/stages-5-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20unit,%20tests,%20sonarqube-brightgreen)  

#### `react-build-linting-unit-tests-sonarqube-stage.yaml`  

```text
[X] -> [X] -> [V] -> [V] -> [V] -> [V]
```  
![Stages](<https://img.shields.io/badge/stages-6-red>) ![Enabled](https://img.shields.io/badge/enabled-build,%20linting,%20unit,%20tests,%20sonarqube,%20stage-brightgreen)  

---

</details>

---

## Usage Guide

### Profile Naming Convention

```
<apptype>-<build>-<linting>-<unit-tests>-<sca>-<publish>.yaml
```

**Stage Options:**
| Stage | Values | Description |
|-------|--------|-------------|
| build | `build`, `none` | Build application |
| linting | `linting`, `none` | Code quality checks |
| unit-tests | `unit-tests`, `none` | Run unit tests |
| sca | `none`, `sonarqube`, `trivy`, `dependency`, `all` | Static code analysis |
| publish | `publish`, `none` | Publish to registry |

---

## Quick Start Examples

### [BASIC] Basic: Build Only
```yaml
extends:
  template: profiles/dotnet/dotnet-build-none-none-none-none.yaml@templates
  parameters:
    applicationFolder: 'src/MyApp'
```

### [STANDARD] Standard: Build + Lint + Test
```yaml
extends:
  template: profiles/dotnet/dotnet-build-linting-unit-tests-none-none.yaml@templates
  parameters:
    applicationFolder: 'src/MyApp'
    dotnetVersion: '8.0.x'
```

### [ADVANCED] Advanced: Add Single SCA Tool
```yaml
extends:
  template: profiles/dotnet/dotnet-build-linting-unit-tests-sonarqube-none.yaml@templates
  parameters:
    applicationFolder: 'src/MyApp'
    sonarQubeProjectKey: 'my-project'
```

### [COMPLETE] Complete: Full Pipeline
```yaml
extends:
  template: profiles/dotnet/dotnet-build-linting-unit-tests-all-publish.yaml@templates
  parameters:
    applicationFolder: 'src/MyApp'
    sonarQubeProjectKey: 'my-project'
    trivySeverity: 'HIGH,CRITICAL'
    acrName: 'mycompanyacr'
    imageName: 'my-app'
```

---

## Profile Selection Guide

| Scenario | Recommended Profile | Category |
|----------|-------------------|----------|
| Quick build test | `*-build-none-none-none-none.yaml` | [BASIC] |
| Development phase | `*-build-linting-none-none-none.yaml` | [BASIC] |
| Testing phase | `*-build-linting-unit-tests-none-none.yaml` | [STANDARD] |
| Code review | `*-build-linting-unit-tests-sonarqube-none.yaml` | [ADVANCED] |
| Pre-production | `*-build-linting-unit-tests-all-none.yaml` | [ADVANCED] |
| Production deploy | `*-build-linting-unit-tests-all-publish.yaml` | [COMPLETE] |

---

## SCA Tool Comparison

| Tool | Focus | Speed | Profile Suffix |
|------|-------|-------|----------------|
| **SonarQube** | Code quality & security | Medium | `-sonarqube-*` |
| **Trivy** | Vulnerability scanning | Fast | `-trivy-*` |
| **Dependency** | Dependency check | Medium | `-dependency-*` |
| **All** | Comprehensive (parallel) | Medium | `-all-*` |

---

## Progressive Pipeline Adoption

Start simple and add stages as your project matures:

```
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
```

---

## Learn More

- Template Structure Documentation
- Adding Custom Stages Guide  
- Parameter Reference Guide
- Troubleshooting Guide

---

**Last Updated:** 2025-10-09 10:16:45  
**Generator:** Fully Dynamic Profile Generator v2.0
