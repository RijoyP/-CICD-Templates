param(
    [string]$TemplatesPath = ".\app\templates\stages",
    [string]$ProfilesPath = ".\app\profiles"
)

# Ensure profiles directory exists
if (-not (Test-Path $ProfilesPath)) { New-Item -ItemType Directory -Path $ProfilesPath | Out-Null }

$stageOrder = @("build","linting","test","sca","publish")
$appTypes = @("react","dotnet","java","node")

foreach ($app in $appTypes) {
    Write-Host "Generating profiles for $app..."

    # Generate all 2^5 stage combinations
    for ($i=0; $i -lt [math]::Pow(2, $stageOrder.Count); $i++) {
        $flags = [Convert]::ToString($i,2).PadLeft($stageOrder.Count,'0').ToCharArray()
        $combo = @{}
        for ($j=0; $j -lt $stageOrder.Count; $j++) {
            $combo[$stageOrder[$j]] = if ($flags[$j] -eq '1') { $true } else { $false }
        }

        # Build profile filename
        $fileNameParts = @($app)
        foreach ($stage in $stageOrder) {
            if ($combo[$stage]) { $fileNameParts += $stage } else { $fileNameParts += "none" }
        }
        $fileName = ($fileNameParts -join "-") + ".yaml"
        $filePath = Join-Path $ProfilesPath $fileName

        # Build YAML stages
        $yaml = @()

        foreach ($stage in $stageOrder) {
            $skipStage = if ($combo[$stage]) { "false" } else { "true" }

            switch ($stage) {
                "build" {
                    $yaml += @(
                        '- template: ../templates/stages/build-' + $app + '.yaml'
                        '  parameters:'
                        '    applicationFolder: ${{ parameters.applicationFolder }}'
                        '    dotnetVersion: ${{ parameters.dotnetVersion }}'
                        '    nodeVersion: ${{ parameters.nodeVersion }}'
                        '    skipStage: ' + $skipStage
                    )
                }
                "linting" {
                    $yaml += @(
                        '- template: ../templates/stages/linting-' + $app + '.yaml'
                        '  parameters:'
                        '    applicationFolder: ${{ parameters.applicationFolder }}'
                        '    skipStage: ' + $skipStage
                    )
                }
                "test" {
                    $yaml += @(
                        '- template: ../templates/stages/unit-tests-' + $app + '.yaml'
                        '  parameters:'
                        '    applicationFolder: ${{ parameters.applicationFolder }}'
                        '    unitTestProject: ${{ parameters.unitTestProject }}'
                        '    dotnetVersion: ${{ parameters.dotnetVersion }}'
                        '    nodeVersion: ${{ parameters.nodeVersion }}'
                        '    skipStage: ' + $skipStage
                    )
                }
                "sca" {
                    $yaml += @(
                        '- template: ../templates/stages/sca-sonarqube.yaml'
                        '  parameters:'
                        '    projectKey: ${{ parameters.projectKey }}'
                        '    projectName: ${{ parameters.projectName }}'
                        '    sources: ${{ parameters.sources }}'
                        '    skipStage: ' + $skipStage
                    )
                }
                "publish" {
                    $yaml += @(
                        '- template: ../templates/stages/publish-acr.yaml'
                        '  parameters:'
                        '    imageName: ${{ parameters.imageName }}'
                        '    dockerRegistryServiceConnection: ${{ parameters.dockerRegistryServiceConnection }}'
                        '    dockerRegistry: ${{ parameters.dockerRegistry }}'
                        '    skipStage: ' + $skipStage
                    )
                }
            }
        }

        # Write the profile YAML to file
        Set-Content -Path $filePath -Value ($yaml -join "`n")
        Write-Host "Generated $filePath"
    }
}

Write-Host "All profiles generated successfully."
