#requires -Version 7.2
[CmdletBinding(SupportsShouldProcess)]
param(
    [ValidateSet('Designer', 'Enterprise')][string]$Mode = 'Designer',
    [switch]$AllowScheduledJobs
)
. "$PSScriptRoot/common.ps1"
if ($Mode -eq 'Enterprise' -and !$AllowScheduledJobs) {
    throw 'В Предприятии могут запуститься задания MOEX и Access. Проверьте настройки и явно укажите -AllowScheduledJobs.'
}
if ($PSCmdlet.ShouldProcess($db, "Открыть 1С в режиме $Mode")) {
    $start = [Diagnostics.ProcessStartInfo]::new($platform)
    $start.UseShellExecute = $false
    foreach ($arg in $Mode, '/F', $db) { $start.ArgumentList.Add($arg) }
    [Diagnostics.Process]::Start($start) | Select-Object Id, ProcessName
}
