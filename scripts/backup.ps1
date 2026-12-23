#requires -Version 7.2
[CmdletBinding(SupportsShouldProcess)]
param()
. "$PSScriptRoot/common.ps1"
if ($PSCmdlet.ShouldProcess($db, "Создать копию .dt в $($config.backups)")) {
    Backup-DevDatabase
}
