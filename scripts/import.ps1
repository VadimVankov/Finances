#requires -Version 7.2
[CmdletBinding(SupportsShouldProcess)]
param([switch]$Apply, [switch]$AllowObjectRemoval)
. "$PSScriptRoot/common.ps1"
if (!$Apply -and !$WhatIfPreference) {
    throw 'Для предпросмотра укажите -WhatIf. Для загрузки конфигурации из src укажите -Apply.'
}
if ($PSCmdlet.ShouldProcess($db, "Сверить состав, создать .dt и загрузить конфигурацию из $src")) {
    $current = Export-DevConfiguration
    Test-DevImport -Current $current -Source $src -AllowObjectRemoval:$AllowObjectRemoval
    $backup = Backup-DevDatabase
    Write-Host "Копия перед загрузкой $backup"
    $null = Invoke-Designer 'import' @('/LoadConfigFromFiles', $src)
    Write-Output 'Конфигурация загружена. Обновление конфигурации базы данных выполняется отдельно.'
}
