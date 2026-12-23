#requires -Version 7.2
[CmdletBinding()]
param()
. "$PSScriptRoot/common.ps1"
$log = Invoke-Designer 'check' @('/CheckConfig', '-ConfigLogicalIntegrity', '-IncorrectReferences',
                                  '-Server', '-ThinClient', '-ExtendedModulesCheck')
if ((Get-Item -LiteralPath $log).Length -gt 3) {
    Get-Content -LiteralPath $log | Out-Host
}
Write-Output "Проверка 1С завершена с кодом 0. Журнал $log"
