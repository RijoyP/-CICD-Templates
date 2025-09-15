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

    # Generate all 32 combinations for 5 stages (2^5)
    for ($i=0; $i -lt [math]::Pow(2, $stageOrder.Count); $i++) {
        $flags = [Convert]::ToString($i,2).PadLeft($stageOrder.Count,'0').ToCharArray()
        $combo = @{}
        for ($j=0; $j -lt $stageOrder.Count; $j++) { 
            $combo[$stageOrder[$j]] = if ($flags[$j] -eq '1') { $true } else { $false } 
        }

        # Construct file name
        $fileNameParts = @($app)
        foreach ($stage in $stageOrder) {
            if ($combo[$stage]) { $fileNameParts += $stage } else { $fileNameParts += "none" }
        }
        $fileName = ($fileNameParts -join "-") + ".yaml"
        $filePath = Join-Path $ProfilesPath $fileName

        # Build YAML content
        $yaml = @()
        foreach ($stage in $stageOrder) {
            $skipStage = if ($combo[$stage]) { "false" } else { "true" }
            switch ($stage) {
                "build"   { $yaml += "- template: ../templates/stages/build-$app.yaml`n  parameters:`n    applicationFolder: ''`n    dotnetVersion: ''`n    nodeVersion: ''`n    skipStage: $skipStage" }
                "linting" { $yaml += "- template: ../templates/stages/linting-$app.yaml`n  parameters:`n    applicationFolder: ''`n    skipStage: $skipStage" }
                "test"    { $yaml += "- template: ../templates/stages/unit-tests-$app.yaml`n  parameters:`n    applicationFolder: ''`n    unitTestProject: ''`n    dotnetVersion: ''`n    nodeVersion: ''`n    skipStage: $skipStage" }
                "sca"     { $yaml += "- template: ../templates/stages/sca-sonarqube.yaml`n  parameters:`n    projectKey: ''`n    projectName: ''`n    sources: ''`n    skipStage: $skipStage" }
                "publish" { $yaml += "- template: ../templates/stages/publish-acr.yaml`n  parameters:`n    imageName: ''`n    dockerRegistryServiceConnection: ''`n    dockerRegistry: ''`n    skipStage: $skipStage" }
            }
        }

        Set-Content -Path $filePath -Value "parameters:`n  applicationFolder: ''`n  dotnetVersion: ''`n  nodeVersion: ''`n  unitTestProject: ''`n  projectKey: ''`n  projectName: ''`n  sources: ''`n  imageName: ''`n  dockerRegistryServiceConnection: ''`n  dockerRegistry: ''`n`nstages:`n$($yaml -join "`n")"
        Write-Host "Generated $filePath"
    }
}
