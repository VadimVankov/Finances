#requires -Version 7.2
[CmdletBinding(SupportsShouldProcess)]
param([switch]$Apply)
. "$PSScriptRoot/common.ps1"
if (!$Apply -and !$WhatIfPreference) {
    throw 'Для предпросмотра укажите -WhatIf. Для обновления базы укажите -Apply.'
}
if ($PSCmdlet.ShouldProcess($db, 'Проверить конфигурацию, создать .dt и обновить конфигурацию базы данных')) {
    $current = Export-DevConfiguration
    $null = Read-Configuration $current
    & "$PSScriptRoot/check.ps1"
    $backup = Backup-DevDatabase
    Write-Host "Копия перед обновлением $backup"
    $null = Invoke-Designer 'update' @('/UpdateDBCfg')
    Write-Output 'Обновление конфигурации базы данных завершено.'
}
