#requires -Version 7.2
[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$target = Join-Path $root '.local/tools/bsl-ls-1.0.7'
if (Test-Path -LiteralPath $target) { throw "Каталог уже существует. Проверьте $target" }
$null = [IO.Directory]::CreateDirectory((Join-Path $root '.build/tools'))
$archive = Join-Path $root '.build/tools/bsl-language-server_win-1.0.7.zip'
$url = 'https://github.com/1c-syntax/bsl-language-server/releases/download/v1.0.7/bsl-language-server_win.zip'
$sha256 = 'fed523e3b6d1d64c65a0df08ff74088c4d26eb3c550a2ff776c84ac2c8655c30'
if (!(Test-Path -LiteralPath $archive) -or (Get-FileHash -LiteralPath $archive).Hash -ne $sha256) {
    $ProgressPreference = 'SilentlyContinue'
    Invoke-WebRequest -Uri $url -OutFile $archive -TimeoutSec 300
}
if ((Get-FileHash -LiteralPath $archive).Hash -ne $sha256) { throw 'Не совпадает SHA-256 дистрибутива BSL LS.' }
Expand-Archive -LiteralPath $archive -DestinationPath $target
Write-Host "BSL Language Server 1.0.7 | $target"
