#requires -Version 7.2
[CmdletBinding(SupportsShouldProcess)]
param(
    [ValidateSet('Designer', 'Enterprise')][string]$Mode = 'Designer',
    [switch]$AllowScheduledJobs,
    [switch]$DisableScheduledJobs,
    [switch]$PassThru
)
. "$PSScriptRoot/common.ps1"
if ($Mode -eq 'Enterprise' -and $AllowScheduledJobs.IsPresent -eq $DisableScheduledJobs.IsPresent) {
    throw 'Для Предприятия выберите один режим заданий: -DisableScheduledJobs для проверки или -AllowScheduledJobs для обычного запуска.'
}
if ($Mode -eq 'Designer' -and ($AllowScheduledJobs -or $DisableScheduledJobs)) {
    throw 'Параметры регламентных заданий применимы только к режиму Enterprise.'
}
$action = "Открыть 1С в режиме $Mode"
if ($DisableScheduledJobs) { $action += ' без выполнения регламентных заданий в этом сеансе' }
if ($PSCmdlet.ShouldProcess($db, $action)) {
    $start = [Diagnostics.ProcessStartInfo]::new($platform)
    $start.UseShellExecute = $false
    foreach ($arg in $Mode, '/F', $db) { $start.ArgumentList.Add($arg) }
    if ($DisableScheduledJobs) {
        $start.ArgumentList.Add('/AllowExecuteScheduledJobs')
        $start.ArgumentList.Add('-Off')
    }
    $process = [Diagnostics.Process]::Start($start)
    if ($PassThru) {
        return $process
    }
    $process | Select-Object Id, ProcessName
}
