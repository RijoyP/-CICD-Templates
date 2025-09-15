param(
    [string]$TemplatesPath = ".\app\templates\stages",
    [string]$ProfilesPath = ".\app\profiles",
    [string]$defaultAppFolder = "src",
    [string]$dotnetVersion = "8.0.x",
    [string]$nodeVersion = "18.x"
)

# Ensure profiles directory exists
if (-not (Test-Path $ProfilesPath)) { New-Item -ItemType Directory -Path $ProfilesPath | Out-Null }

$stageOrder = @("build","linting","test","sca","publish")
$appTypes = @("react","dotnet","java","node")

foreach ($app in $appTypes) {
    Write-Host "Generating profiles for $app..."
    $combinations = @()
    for ($i=0; $i -lt [math]::Pow(2, $stageOrder.Count); $i++) {
        $flags = [Convert]::ToString($i,2).PadLeft($stageOrder.Count,'0').ToCharArray()
        $combo = @{}
        for ($j=0; $j -lt $stageOrder.Count; $j++) { $combo[$stageOrder[$j]] = if ($flags[$j] -eq '1') { $true } else { $false } }
        $combinations += ,$combo
    }

    foreach ($combo in $combinations) {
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
                "build"   { $yaml += "- template: ../templates/stages/build-$app.yaml`n  parameters:`n    applicationFolder: '$defaultAppFolder/$app'`n    dotnetVersion: '$dotnetVersion'`n    nodeVersion: '$nodeVersion'`n    skipStage: $skipStage" }
                "linting" { $yaml += "- template: ../templates/stages/linting-$app.yaml`n  parameters:`n    applicationFolder: '$defaultAppFolder/$app'`n    skipStage: $skipStage" }
                "test"    { $yaml += "- template: ../templates/stages/unit-tests-$app.yaml`n  parameters:`n    applicationFolder: '$defaultAppFolder/$app'`n    unitTestProject: '$defaultAppFolder/$app/tests'`n    dotnetVersion: '$dotnetVersion'`n    nodeVersion: '$nodeVersion'`n    skipStage: $skipStage" }
                "sca"     { $yaml += "- template: ../templates/stages/sca-sonarqube.yaml`n  parameters:`n    projectKey: '$app-sample'`n    projectName: '$app-sample'`n    sources: '$defaultAppFolder/$app'`n    skipStage: $skipStage" }
                "publish" { $yaml += "- template: ../templates/stages/publish-acr.yaml`n  parameters:`n    imageName: '$app-sample'`n    dockerRegistryServiceConnection: 'my-acr-connection'`n    dockerRegistry: 'myacr.azurecr.io'`n    skipStage: $skipStage" }
            }
        }

        Set-Content -Path $filePath -Value "stages:`n$($yaml -join "`n")"
        Write-Host "Generated $filePath"
    }
}
