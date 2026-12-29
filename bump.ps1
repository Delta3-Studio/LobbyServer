param(
    [Parameter(Mandatory, Position = 0)]
    [ValidateSet('major', 'minor', 'patch')]
    [string] $Part
)

$ErrorActionPreference = 'Stop'

Push-Location $PSScriptRoot
try {
    $tags = git tag --list 'v*' --merged HEAD
    if ($LASTEXITCODE) { exit $LASTEXITCODE }

    $current = $tags |
        Where-Object { $_ -match '^v\d+\.\d+\.\d+$' } |
        ForEach-Object { [version] $_.Substring(1) } |
        Sort-Object |
        Select-Object -Last 1
    $current ??= [version] '0.0.0'

    $next = switch ($Part) {
        'major' { "v$($current.Major + 1).0.0" }
        'minor' { "v$($current.Major).$($current.Minor + 1).0" }
        'patch' { "v$($current.Major).$($current.Minor).$($current.Build + 1)" }
    }

    if (git status --porcelain) {
        Write-Warning 'There are uncommitted changes, they will not be part of the tag.'
    }

    git tag $next
    if ($LASTEXITCODE) { exit $LASTEXITCODE }

    Write-Host "v$current -> $next"
    Write-Host "To publish: git push origin $next"
}
finally {
    Pop-Location
}
