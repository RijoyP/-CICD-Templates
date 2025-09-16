param(
    [string]$TemplatesPath = ".\app\templates\stages",
    [string]$ProfilesPath  = ".\app\profiles"
)

if (-not (Test-Path $ProfilesPath)) {
    New-Item -ItemType Directory -Path $ProfilesPath | Out-Null
}

$stageOrder = @("build","linting","unit-tests","sca","publish")
$appTypes   = @("react","dotnet","java","node")

function Get-StageParameters($stageFile) {
    $params = @()
    if (Test-Path $stageFile) {
        $lines = Get-Content $stageFile
        $insideParams = $false
        foreach ($line in $lines) {
            if ($line.Trim() -match "^parameters:") {
                $insideParams = $true
                continue
            }
            if ($insideParams) {
                # Match "- name: something"
                if ($line.Trim() -match "^- name:\s*(\w+)") {
                    $paramName = $Matches[1]
                    if ($paramName -ne "skipStage") { # exclude skipStage
                        $params += $paramName
                    }
                }
                elseif ($line.Trim() -match "^(stages:|jobs:|- template:)") {
                    break
                }
            }
        }
    }
    return $params
}

foreach ($app in $appTypes) {
    Write-Output "🔹 Generating profiles for $app..."
   
    # Collect all possible parameters from stage templates for this app
    $allParams = @()
    foreach ($stage in $stageOrder) {
        if ($stage -eq "sca") {
            $stageFile = Join-Path $TemplatesPath "sca-sonarqube.yaml"
        }
        elseif ($stage -eq "publish") {
            $stageFile = Join-Path $TemplatesPath "publish-acr.yaml"
        }
        else {
            $stageFile = Join-Path $TemplatesPath "$stage-$app.yaml"
        }
        if (Test-Path $stageFile) {
            $allParams += Get-StageParameters $stageFile
        }
    }
    $allParams = $allParams | Sort-Object -Unique

    # Generate all combinations of stage inclusion/exclusion
    for ($i=0; $i -lt [math]::Pow(2, $stageOrder.Count); $i++) {
        $flags = [Convert]::ToString($i,2).PadLeft($stageOrder.Count,'0').ToCharArray()
        $combo = @{}
        for ($j=0; $j -lt $stageOrder.Count; $j++) {
            $combo[$stageOrder[$j]] = if ($flags[$j] -eq '1') { $true } else { $false }
        }

        $fileNameParts = @($app)
        foreach ($stage in $stageOrder) {
            if ($combo[$stage]) { $fileNameParts += $stage } else { $fileNameParts += "none" }
        }
        $fileName = ($fileNameParts -join "-") + ".yaml"
        $filePath = Join-Path $ProfilesPath $fileName

        # Parameters section
        $paramsSection = @("parameters:")
        foreach ($param in $allParams) {
            $paramsSection += "  ${param}: ''"
        }

        # Stage YAML
        $yaml = @()
        foreach ($stage in $stageOrder) {
            $skipStage = if ($combo[$stage]) { "false" } else { "true" }

            if ($stage -eq "sca") {
                $yaml += @(
                    "- template: ../templates/stages/sca-sonarqube.yaml"
                    "  parameters:"
                )
                foreach ($param in (Get-StageParameters (Join-Path $TemplatesPath "sca-sonarqube.yaml"))) {
                    $yaml += "    ${param}: " + '${{ parameters.' + $param + ' }}'
                }
                $yaml += "    skipStage: $skipStage"
            }
            elseif ($stage -eq "publish") {
                $yaml += @(
                    "- template: ../templates/stages/publish-acr.yaml"
                    "  parameters:"
                )
                foreach ($param in (Get-StageParameters (Join-Path $TemplatesPath "publish-acr.yaml"))) {
                    $yaml += "    ${param}: " + '${{ parameters.' + $param + ' }}'
                }
                $yaml += "    skipStage: $skipStage"
            }
            else {
                $stageFile = Join-Path $TemplatesPath "$stage-$app.yaml"
                if (Test-Path $stageFile) {
                    $yaml += @(
                        "- template: ../templates/stages/$stage-$app.yaml"
                        "  parameters:"
                    )
                    foreach ($param in (Get-StageParameters $stageFile)) {
                        $yaml += "    ${param}: " + '${{ parameters.' + $param + ' }}'
                    }
                    $yaml += "    skipStage: $skipStage"
                }
            }
        }

        # Write profile YAML
        Set-Content -Path $filePath -Value ($paramsSection + $yaml -join "`n")
        Write-Output "✅ Generated $filePath"
    }
}

Write-Output "🎉 All profiles generated successfully."

# -----------------------
# README Generation
# -----------------------

$readmePath = Join-Path $ProfilesPath "README.md"
$readmeContent = @()
$readmeContent += "# Azure DevOps Deployment Profiles"
$readmeContent += ""
$readmeContent += "This document lists all the auto-generated deployment profiles and their stage combinations."
$readmeContent += ""
$readmeContent += "| Profile | Build | Linting | Unit Test | SCA | Publish |"
$readmeContent += "|---------|-------|---------|-----------|-----|---------|"

Get-ChildItem -Path $ProfilesPath -Filter "*.yaml" | Sort-Object Name | ForEach-Object {
    $fileName = $_.Name
    $stages = $fileName -replace "\.yaml$", "" -split "-"
    $app = $stages[0]
    $stageFlags = $stages[1..($stages.Length-1)]

    $symbols = foreach ($s in $stageFlags) {
        if ($s -eq "none") { "❌" } else { "✅" }
    }

    $readmeContent += "| $fileName | " + ($symbols -join " | ") + " |"
}

Set-Content -Path $readmePath -Value ($readmeContent -join "`n")
Write-Output "📘 README generated at $readmePath"
