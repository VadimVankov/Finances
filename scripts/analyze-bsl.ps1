#requires -Version 7.2
[CmdletBinding()]
param()
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$server = Join-Path $root '.local/tools/bsl-ls-1.0.7/bsl-language-server/bsl-language-server.exe'
if (!(Test-Path -LiteralPath $server -PathType Leaf)) { throw 'Запустите ./scripts/install-bsl.ps1' }
$baseline = Get-Content -LiteralPath "$root/tests/bsl-baseline.json" -Raw | ConvertFrom-Json -AsHashtable
$folder = Join-Path $root ".build/analysis/$(Get-Date -Format 'yyyyMMdd-HHmmss-fffffff')"
$issues = [Collections.Generic.List[object]]::new()
$regressions = [Collections.Generic.List[string]]::new()
# BSL LS должен видеть метаданные основной конфигурации в запросах расширения.
# Для анализа собираем копию в .build. Загружать эту копию в 1С нельзя.
$model = Join-Path $folder 'model'
$null = [IO.Directory]::CreateDirectory($folder)
Copy-Item -LiteralPath "$root/src" -Destination $model -Recurse
$extension = Join-Path $root 'tests/FinancesTests'
$modules = @(([xml](Get-Content "$extension/Configuration.xml" -Raw)).MetaDataObject.Configuration.ChildObjects.CommonModule)
$configPath = Join-Path $model 'Configuration.xml'
$config = [xml](Get-Content -LiteralPath $configPath -Raw)
$objects = $config.MetaDataObject.Configuration.ChildObjects
foreach ($name in $modules) {
    if (Test-Path -LiteralPath "$model/CommonModules/$name.xml") { throw "Совпадение имён модулей $name" }
    Copy-Item -LiteralPath "$extension/CommonModules/$name.xml", "$extension/CommonModules/$name" -Destination "$model/CommonModules" -Recurse
    $node = $config.CreateElement('CommonModule', $objects.NamespaceURI)
    $node.InnerText = $name
    $null = $objects.AppendChild($node)
}
$config.Save($configPath)
$options = Get-Content -LiteralPath "$root/.bsl-language-server.json" -Raw | ConvertFrom-Json
$options.excludePaths = @()
$options | ConvertTo-Json -Depth 20 | Set-Content -LiteralPath "$folder/options.json" -Encoding utf8
$log = Join-Path $folder 'analysis.log'
$start = [Diagnostics.ProcessStartInfo]::new($server)
$start.WorkingDirectory = $model
$start.UseShellExecute = $false
$start.WindowStyle = 'Hidden'
$start.Environment['SPRING_MAIN_WEB_APPLICATION_TYPE'] = 'none'
$start.RedirectStandardOutput = $true
$start.RedirectStandardError = $true
foreach ($arg in 'analyze', '-c', "$folder/options.json", '-w', $model, '-s', $model, '-r', 'json', '-o', $folder) {
    $start.ArgumentList.Add($arg)
}
$process = [Diagnostics.Process]::Start($start)
try {
    $stdout = $process.StandardOutput.ReadToEndAsync()
    $stderr = $process.StandardError.ReadToEndAsync()
    if (!$process.WaitForExit(300000)) { throw "Истекли 5 минут. Проверьте процесс $($process.Id)." }
    $stdout.Result, $stderr.Result | Set-Content -LiteralPath $log
    if ($process.ExitCode) { throw "Ошибка анализа. Журнал $log" }
} finally {
    $process.Dispose()
}

$report = Get-Content -LiteralPath "$folder/bsl-json.json" -Raw | ConvertFrom-Json
$files = @(Get-ChildItem -LiteralPath $model -File -Recurse -Filter '*.bsl')
$paths = @($report.fileinfos | ForEach-Object { ([uri]$_.path).LocalPath })
if (!$files.Count -or (Compare-Object $files.FullName $paths)) {
    throw "Неполный список модулей в $folder/bsl-json.json"
}
foreach ($file in $report.fileinfos) {
    $path = [IO.Path]::GetRelativePath($model, ([uri]$file.path).LocalPath).Replace('\', '/')
    $prefix = if ($path -match '^CommonModules/([^/]+)/' -and $Matches[1] -in $modules) { 'tests/FinancesTests' } else { 'src' }
    $path = "$prefix/$path"
    foreach ($item in $file.diagnostics) {
        $issues.Add([pscustomobject]@{
            File = $path
            Line = $item.range.start.line + 1
            Severity = $item.severity
            Code = $item.code
            Message = $item.message
        })
    }
    foreach ($group in ($file.diagnostics | Where-Object severity -eq Error | Group-Object code)) {
        $allowed = 0
        if ($baseline.ContainsKey($path)) { $allowed = [int]$baseline[$path][$group.Name] }
        if ($group.Count -gt $allowed) {
            $regressions.Add("$path $($group.Name) $($group.Count) > $allowed")
        }
    }
}
$expected = @(Get-ChildItem -LiteralPath "$root/src", "$root/tests" -Recurse -File -Filter '*.bsl')
if ($files.Count -ne $expected.Count) { throw 'Есть модули вне модели анализа. Проверьте состав исходников.' }
Write-Host "BSL LS | модулей $($files.Count)"
$issues | Export-Csv -LiteralPath "$folder/issues.csv" -Encoding utf8BOM
$issues | Group-Object Severity | Select-Object Name, Count | Format-Table | Out-Host
Write-Host "Отчёты $folder"
if ($regressions.Count) {
    $regressions | Out-Host
    throw 'Число диагностик Error выросло. Проверьте указанные модули.'
}
