#requires -Version 7.2
[CmdletBinding()]
param()
. "$PSScriptRoot/common.ps1"
[pscustomobject]@{
    Platform = $platform
    Version = $version
    Database = $db
    DataFileBytes = $dbFile.Length
    Source = $src
    Backups = $config.backups
    SourceConfiguration = (Test-Path -LiteralPath (Join-Path $src 'Configuration.xml') -PathType Leaf)
}
