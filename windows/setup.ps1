# Setup no Windows: o container e Linux, entao o binario baixado para a
# pasta data/ tem que ser o mprime Linux64, nao o prime95.exe do Windows.
# A configuracao roda dentro de um container descartavel, com o mesmo
# volume, e so depois o servico sobe em segundo plano.

$ErrorActionPreference = "Stop"

Write-Host ">>> Preparing environment"

$base = Split-Path -Parent $MyInvocation.MyCommand.Path
$root = Resolve-Path "$base\.."
$data = "$root\data"

New-Item -ItemType Directory -Force -Path $data | Out-Null

Set-Location $data

Write-Host ">>> Downloading mprime Linux64 (official binary, runs in the container)"

Invoke-WebRequest -Uri "https://www.mersenne.org/download/software/v30/30.19/p95v3019b20.linux64.tar.gz" -OutFile "mprime.tar.gz"

Write-Host ">>> Extracting"

# tar.exe acompanha o Windows 10/11
tar -xzf mprime.tar.gz

Set-Location $root

Write-Host ""
Write-Host ">>> IMPORTANT STEP"
Write-Host "The mprime configuration menu will open inside a temporary container."
Write-Host "Set your GIMPS username and preferences, then exit the menu."
Write-Host ""

docker compose run --rm mprime ./mprime -m

Write-Host ">>> Starting container"

docker compose up -d

Write-Host ">>> Done!"
Write-Host ">>> mprime is now running inside Docker"
