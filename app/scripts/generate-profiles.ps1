param(
    [string]$TemplatesPath = ".\app\templates\stages",
    [string]$ProfilesPath = ".\app\profiles"
)

if (-not (Test-Path $ProfilesPath)) { New-Item -ItemType Directory -Path $ProfilesPath | Out-Null }

$stageOrder = @("build","linting","test","sca","publish")
$appTypes = @("react","dotnet","java","node")

foreach ($app in $appTypes) {
    Write-Host "Generating profiles for $app..."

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

        $yaml = @()
        foreach ($stage in $stageOrder) {
            $skipStage = if ($combo[$stage]) { "false" } else { "true" }

            switch ($stage) {
                "build" {
                    $yaml += "- template: ../templates/stages/build-$app.yaml`n  parameters:`n    applicationFolder: \${{ parameters.applicationFolder }}`n    dotnetVersion: \${{ parameters.dotnetVersion }}`n    nodeVersion: \${{ parameters.nodeVersion }}`n    skipStage: $skipStage"
                }
                "linting" {
                    $yaml += "- template: ../templates/stages/linting-$app.yaml`n  parameters:`n    applicationFolder: \${{ parameters.applicationFolder }}`n    skipStage: $skipStage"
                }
                "test" {
                    $yaml += "- template: ../templates/stages/unit-tests-$app.yaml`n  parameters:`n    applicationFolder: \${{ parameters.applicationFolder }}`n    unitTestProject: \${{ parameters.unitTestProject }}`n    dotnetVersion: \${{ parameters.dotnetVersion }}`n    nodeVersion: \${{ parameters.nodeVersion }}`n    skipStage: $skipStage"
                }
                "sca" {
                    $yaml += "- template: ../templates/stages/sca-sonarqube.yaml`n  parameters:`n    projectKey: \${{ parameters.projectKey }}`n    projectName: \${{ parameters.projectName }}`n    sources: \${{ parameters.sources }}`n    skipStage: $skipStage"
                }
                "publish" {
                    $yaml += "- template: ../templates/stages/publish-acr.yaml`n  parameters:`n    imageName: \${{ parameters.imageName }}`n    dockerRegistryServiceConnection: \${{ parameters.dockerRegistryServiceConnection }}`n    dockerRegistry: \${{ parameters.dockerRegistry }}`n    skipStage: $skipStage"
                }
            }
        }

        # Write profile with parameters section referencing application team values
        $paramsSection = @"
parameters:
  applicationFolder: ''
  dotnetVersion: ''
  nodeVersion: ''
  unitTestProject: ''
  projectKey: ''
  projectName: ''
  sources: ''
  imageName: ''
  dockerRegistryServiceConnection: ''
  dockerRegistry: ''
"@

        Set-Content -Path $filePath -Value "$paramsSection`nstages:`n$($yaml -join "`n")"
        Write-Host "Generated $filePath"
    }
}
