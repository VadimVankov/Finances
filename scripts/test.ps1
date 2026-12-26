#requires -Version 7.2
[CmdletBinding()]
param([switch]$OnlyYAxUnit)
. "$PSScriptRoot/common.ps1"

if (!$OnlyYAxUnit) { & "$PSScriptRoot/analyze-bsl.ps1" }
$comparison = & "$PSScriptRoot/compare.ps1"
if ($comparison.Changed -or $comparison.OnlyInSource -or $comparison.OnlyInExport) {
    throw "Выгрузка DEV отличается от src. Сравнение $($comparison.Report)"
}

$ib = Join-Path (Split-Path $platform) 'ibcmd.exe'
function Invoke-TestIb {
    & $ib @args "--db-path=$db" "--data=$build/yaxunit/data"
    if ($LASTEXITCODE) { throw "Ошибка ibcmd при выполнении $args" }
}

function Assert-EngineProtection {
    $info = (Invoke-TestIb extension info --name=YAXUNIT) -join [Environment]::NewLine
    if ($info -notmatch '(?m)^version\s*:\s*"25\.12"' -or
        $info -notmatch '(?m)^hash-sum\s*:\s*"lra4BrMlENhV9lrqMu3kkKDdsoI="' -or
        $info -notmatch '(?m)^active\s*:\s*yes' -or
        $info -notmatch '(?m)^safe-mode\s*:\s*yes' -or
        $info -notmatch '(?m)^unsafe-action-protection\s*:\s*yes') {
        throw 'Проверьте версию, контрольную сумму, активность и защиту расширения YAXUNIT в DEV.'
    }
}

# Сверяем само расширение до запуска. Тесты не должны незаметно исполнять старый модуль.
function Assert-TestExtension([string]$Export) {
    Invoke-TestIb config export --extension=FinancesTests $Export
    $source = Join-Path $root 'tests/FinancesTests'
    $expected = @(Get-ChildItem -LiteralPath $source -File -Recurse)
    $actual = @(Get-ChildItem -LiteralPath $Export -File -Recurse)
    if ($expected.Count -ne $actual.Count) { throw "Состав FinancesTests изменился. Выгрузка $Export" }
    foreach ($item in $expected) {
        $path = [IO.Path]::GetRelativePath($source, $item.FullName)
        $live = Join-Path $Export $path
        if (!(Test-Path -LiteralPath $live -PathType Leaf) -or
            (Get-FileHash -LiteralPath $item.FullName).Hash -ne (Get-FileHash -LiteralPath $live).Hash) {
            throw "В DEV отличается FinancesTests/$path. Сверьте с $Export перед обновлением."
        }
    }
}

Assert-EngineProtection
$runId = New-RunId
$folder = [IO.Directory]::CreateDirectory((Join-Path $build "tests/$runId")).FullName
Assert-TestExtension (Join-Path $folder 'extension')
$settings = Join-Path $folder 'run.json'
$report = Join-Path $folder 'junit.xml'
$exitFile = Join-Path $folder 'exit-code.txt'
$log = Join-Path $folder 'enterprise.log'
@{
    filter = @{ extensions = @('FinancesTests'); modules = @('ФТ_Регрессия') }
    reportPath = $report
    reportFormat = 'jUnit'
    exitCode = $exitFile
    closeAfterTests = $true
    showReport = $false
    logging = @{ file = (Join-Path $folder 'yaxunit.log'); level = 'info' }
} | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath $settings -Encoding utf8
$start = [Diagnostics.ProcessStartInfo]::new($platform)
$start.UseShellExecute = $false
$start.WindowStyle = 'Hidden'
$start.WorkingDirectory = $root
$arguments = @(
    'ENTERPRISE', '/F', $db, '/AllowExecuteScheduledJobs', '-Off'
    '/DisableStartupDialogs', '/DisableStartupMessages', '/Out', $log
    '/C', "RunUnitTests=$settings"
)
foreach ($arg in $arguments) { $start.ArgumentList.Add($arg) }
Write-Host "YAxUnit | $folder"
try {
    Invoke-TestIb extension update --name=YAXUNIT --safe-mode=no --unsafe-action-protection=no
    $process = [Diagnostics.Process]::Start($start)
    try {
        if (!$process.WaitForExit(240000)) {
            throw "Истекли 4 минуты. Проверьте процесс $($process.Id) перед повторным запуском."
        }
        $code = $process.ExitCode
    } finally {
        $process.Dispose()
    }
} finally {
    Invoke-TestIb extension update --name=YAXUNIT --safe-mode=yes --unsafe-action-protection=yes
    Assert-EngineProtection
}
if ($code -ne 0 -or !(Test-Path -LiteralPath $report) -or !(Test-Path -LiteralPath $exitFile)) {
    throw "Сеанс не сформировал полный результат. Код процесса $code. Журнал $log"
}
$xml = [xml](Get-Content -LiteralPath $report -Raw)
$cases = @($xml.SelectNodes('//testcase'))
$failures = $xml.SelectNodes('//failure | //error | //skipped')
if ((Get-Content -LiteralPath $exitFile -Raw).Trim() -ne '0' -or $failures.Count) {
    throw "Есть ошибки или пропущенные сценарии. Отчёт $report"
}
$expectedNames = @(Select-String -LiteralPath "$root/tests/FinancesTests/CommonModules/ФТ_Регрессия/Ext/Module.bsl" -Pattern 'ДобавитьСерверныйТест\("([^"]+)"\)' |
    ForEach-Object { $_.Matches[0].Groups[1].Value })
if ($cases.Count -ne 23 -or (Compare-Object $expectedNames $cases.name -CaseSensitive) -or
    $xml.SelectNodes('//testcase[@context!="Сервер"]').Count) {
    throw "Неожиданный состав серверных тестов. Отчёт $report"
}
$properties = @{}
foreach ($item in $xml.SelectNodes('/testsuites/properties/property')) { $properties[$item.name] = $item.value }
if ($properties.Конфигурация -ne 'Финансы' -or $properties.ВерсияПлатформы -ne $version -or
    $properties.ВерсияКонфигурации -ne (Read-Configuration $src).Properties.Version -or
    $properties.ВерсияТестовогоДвижка -ne '25.12') {
    throw "Версии в отчёте не совпали с настройками проекта. Отчёт $report"
}
if ((Get-Content -LiteralPath $log) -cnotcontains "FINANCES_ROLLBACK_OK $($cases.Count)") {
    throw "Нет подтверждения отката всех тестовых данных. Журнал $log"
}
Write-Host "YAxUnit | пройдено $($cases.Count) | откат подтверждён | $report"
