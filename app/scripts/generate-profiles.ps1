param(
    [string]$TemplatesPath = ".\app\templates\stages",
    [string]$ProfilesPath = ".\app\profiles"
)

# Ensure profiles directory exists
if (-not (Test-Path $ProfilesPath)) {
    New-Item -ItemType Directory -Path $ProfilesPath | Out-Null
}

# Define stages
$stageOrder = @("build", "linting", "test", "sca", "publish")

# Define app types
$appTypes = @("react", "dotnet", "java", "node")

foreach ($app in $appTypes) {
    Write-Host "Generating profiles for $app..."

    # Generate all combinations of stage inclusion/exclusion
    $combinations = @()
    for ($i = 0; $i -lt [math]::Pow(2, $stageOrder.Count); $i++) {
        $flags = [Convert]::ToString($i, 2).PadLeft($stageOrder.Count, '0').ToCharArray()
        $combo = @{}
        for ($j = 0; $j -lt $stageOrder.Count; $j++) {
            $combo[$stageOrder[$j]] = if ($flags[$j] -eq '1') { $true } else { $false }
        }
        $combinations += ,$combo
    }

    foreach ($combo in $combinations) {
        # Create filename based on selected stages
        $fileNameParts = @($app)
        foreach ($stage in $stageOrder) {
            if ($combo[$stage]) {
                $fileNameParts += $stage
            }
            else {
                $fileNameParts += "none"
            }
        }
        $fileName = ($fileNameParts -join "-") + ".yaml"
        $filePath = Join-Path $ProfilesPath $fileName

        # Build YAML content
        $yaml = @()
        foreach ($stage in $stageOrder) {
            if ($combo[$stage]) {
                switch ($stage) {
                    "build"   { $yaml += "- template: ../templates/stages/build-$app.yaml" }
                    "linting" { $yaml += "- template: ../templates/stages/linting-$app.yaml" }
                    "test"    { $yaml += "- template: ../templates/stages/unit-tests-$app.yaml" }
                    "sca"     { $yaml += "- template: ../templates/stages/sca-sonarqube.yaml"; }
                    "publish" { $yaml += "- template: ../templates/stages/publish-acr.yaml"; }
                }
            }
        }

        # If no stages at all -> skip
        if ($yaml.Count -eq 0) { continue }

        # Write to file
        Set-Content -Path $filePath -Value "stages:`n$($yaml -join "`n")"
        Write-Host "Generated $filePath"
    }
}
