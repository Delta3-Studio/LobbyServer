$ErrorActionPreference = 'Stop'
$image = 'lucasteles/lobby-server'

Push-Location $PSScriptRoot
try {
    dotnet tool restore
    if ($LASTEXITCODE) { exit $LASTEXITCODE }

    $version = dotnet minver --tag-prefix v
    if ($LASTEXITCODE) { exit $LASTEXITCODE }

    docker build --build-arg "VERSION=$version" -t "${image}:$version" -t "${image}:latest" src/LobbyServer
    exit $LASTEXITCODE
}
finally {
    Pop-Location
}
