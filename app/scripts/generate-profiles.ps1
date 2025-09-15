param(
    [string]$appsPath = "app/profiles",
    [string]$templatesPath = "app/templates/stages",
    [string[]]$apps = @("dotnet", "react")
)

# Function: Get parameters defined in each stage template
function Get-StageParameters {
    param([string]$stageFile)

    $params = @()
    if (Test-Path $stageFile) {
        $content = Get-Content $stageFile
        $inParams = $false
        foreach ($line in $content) {
            if ($line -match "parameters:") { 
                $inParams = $true 
                continue 
            }
            if ($inParams -and $line -match "^\s+\w+:") {
                $paramName = $line.Trim().Split(":")[0]
                $params += $paramName
            }
            elseif ($inParams -and $line -match "^\S") {
                break
            }
        }
    }
    return $params
}

# Generate profiles
foreach ($app in $apps) {
    $profileNames = @(
        "build-linting-none-none-none",
        "build-linting-test-none-none",
        "build-none-none-sca-none",
        "build-linting-test-sca-publish"
    )

    foreach ($profile in $profileNames) {
        $filePath = "$appsPath/$app-$profile.yaml"
        $stages = $profile.Split("-")

        # collect all parameters from templates used in this profile
        $allParams = @{}

        $yaml = @()
        $stageFiles = @(
            "build-$app.yaml",
            "linting-$app.yaml",
            "unit-tests-$app.yaml",
            "sca-sonarqube.yaml",
            "publish-acr.yaml"
        )

        for ($i = 0; $i -lt $stageFiles.Count; $i++) {
            $stageFile = Join-Path $templatesPath $stageFiles[$i]
            $stageKey = $stages[$i]
            $skipStage = if ($stageKey -eq "none") { "true" } else { "false" }

            $yaml += "- template: ../templates/stages/$($stageFiles[$i])"
            $yaml += "  parameters:"

            foreach ($param in (Get-StageParameters $stageFile)) {
                $allParams[$param] = ""
                # escape $ so PowerShell doesn’t expand it
                $yaml += "    $param: `${{ parameters.$param }}"
            }
            $yaml += "    skipStage: $skipStage"
        }

        # generate parameter section automatically
        $paramsSection = "parameters:`n"
        foreach ($param in $allParams.Keys) {
            $paramsSection += "  $param: ''`n"
        }

        # write file
        Set-Content -Path $filePath -Value "$paramsSection`n$($yaml -join "`n")"
        Write-Host "Generated $filePath"
    }
}
