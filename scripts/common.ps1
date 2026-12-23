#requires -Version 7.2
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$src = Join-Path $root 'src'
$build = Join-Path $root '.build'
$settingsFile = Join-Path $root '.local/settings.json'
if (!(Test-Path -LiteralPath $settingsFile -PathType Leaf)) {
    throw 'Создайте .local/settings.json по образцу scripts/settings.example.json.'
}
$config = Get-Content -LiteralPath $settingsFile -Raw | ConvertFrom-Json
$platform = $config.platform
$db = $config.database
$version = '8.5.1.1529'
if (![IO.Path]::IsPathFullyQualified($platform) -or [IO.Path]::GetFileName($platform) -ine '1cv8.exe' -or
    (Get-Item -LiteralPath $platform).VersionInfo.ProductVersion -ne $version) {
    throw "Нужен 1cv8.exe версии $version."
}
if ($db -notmatch '^[A-Za-z]:\\' -or [IO.Path]::GetFullPath($db) -ine $db -or
    $db -notmatch '\\Финансы_DEV\\Base$') {
    throw 'Разрешена только локальная файловая база в каталоге Финансы_DEV\Base.'
}
if ($config.backups -ine (Join-Path ([IO.Path]::GetDirectoryName($db)) 'Backup')) {
    throw 'Каталог Backup должен находиться рядом с Base.'
}
$dbFile = Get-Item -LiteralPath (Join-Path $db '1Cv8.1CD') -Force
if ($dbFile.PSIsContainer -or $dbFile.Length -eq 0 -or $dbFile.LinkType) {
    throw 'Ожидается непустой файл базы 1Cv8.1CD без ссылок.'
}
for ($dir = $dbFile.Directory; $null -ne $dir; $dir = $dir.Parent) {
    if ($dir.Attributes -band [IO.FileAttributes]::ReparsePoint) {
        throw "Перенаправление пути базы запрещено. Проверьте $dir"
    }
}

function New-RunId {
    Get-Date -Format 'yyyyMMdd-HHmmss-fffffff'
}

function Invoke-Designer {
    param([string]$Operation, [string[]]$Options)
    $logDir = [IO.Directory]::CreateDirectory((Join-Path $build 'logs'))
    $base = Join-Path $logDir.FullName "$(New-RunId)-$Operation"
    $log = "$base.log"
    $resultFile = "$base.result"
    $start = [Diagnostics.ProcessStartInfo]::new($platform)
    $start.UseShellExecute = $false
    $start.WindowStyle = 'Hidden'
    $start.WorkingDirectory = $root
    $arguments = @('DESIGNER', '/F', $db, '/DisableStartupDialogs', '/DisableStartupMessages',
                   '/Out', $log, '/DumpResult', $resultFile) + $Options
    foreach ($arg in $arguments) { $start.ArgumentList.Add($arg) }
    Write-Host "1С $version | $Operation | $db | $log"
    $process = [Diagnostics.Process]::Start($start)
    try {
        if (!$process.WaitForExit(900000)) {
            throw "Истекло 15 минут. Проверьте процесс $($process.Id) перед повторным запуском. Журнал $log"
        }
        $code = $process.ExitCode
    } finally {
        $process.Dispose()
    }
    $result = 'нет результата'
    if (Test-Path -LiteralPath $resultFile -PathType Leaf) {
        $result = ([IO.File]::ReadAllText($resultFile)).Trim()
    }
    if ($code -ne 0 -or $result -ne '0') {
        if (Test-Path -LiteralPath $log) { Get-Content -LiteralPath $log -Tail 15 | Out-Host }
        throw "Ошибка 1С ($Operation). Процесс $code, результат $result. Журнал $log"
    }
    return $log
}

function Export-DevConfiguration {
    $outDir = Join-Path $build "export/$(New-RunId)"
    $null = [IO.Directory]::CreateDirectory($outDir)
    $null = Invoke-Designer 'export' @('/DumpConfigToFiles', $outDir, '-Format', 'Hierarchical')
    foreach ($name in 'Configuration.xml','ConfigDumpInfo.xml') {
        if (!(Test-Path -LiteralPath (Join-Path $outDir $name) -PathType Leaf)) {
            throw "В выгрузке отсутствует $name"
        }
    }
    return $outDir
}

function Backup-DevDatabase {
    $folder = $config.backups
    if (![IO.Path]::IsPathFullyQualified($folder)) { throw 'Укажите абсолютный путь для копий.' }
    $folder = [IO.Path]::GetFullPath($folder)
    foreach ($excluded in $root, $db) {
        if ($folder -ieq $excluded -or $folder.StartsWith("$excluded\", [StringComparison]::OrdinalIgnoreCase)) {
            throw 'Папка резервных копий должна быть вне репозитория и базы.'
        }
    }
    $null = [IO.Directory]::CreateDirectory($folder)
    if ((Get-Item -LiteralPath $folder -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) {
        throw 'Каталог Backup не должен перенаправлять запись.'
    }
    $file = Join-Path $folder "Finances-DEV-$(New-RunId).dt"
    $null = Invoke-Designer 'backup' @('/DumpIB', $file)
    if ((Get-Item -LiteralPath $file).Length -eq 0) { throw 'Пустая выгрузка базы.' }
    return $file
}

function Read-Configuration([string]$Directory) {
    $document = [xml](Get-Content -LiteralPath (Join-Path $Directory 'Configuration.xml') -Raw)
    $configuration = $document.MetaDataObject.Configuration
    if ($configuration.Properties.Name -cne 'Финансы' -or
        $configuration.uuid -ne '455122d4-b430-41e0-b955-84b57b0fd251') {
        throw "Чужая конфигурация в $Directory. Ожидается конфигурация проекта Финансы."
    }
    return $configuration
}

function Test-DevImport {
    param([string]$Current, [string]$Source, [switch]$AllowObjectRemoval)
    $existing = Read-Configuration $Current
    $next = Read-Configuration $Source
    $removed = foreach ($node in $existing.ChildObjects.ChildNodes) {
        $kind = $node.LocalName
        $name = $node.InnerText
        $match = $next.ChildObjects.ChildNodes | Where-Object {
            $_.LocalName -ceq $kind -and $_.InnerText -ceq $name
        }
        if (!$match) { "$kind.$name" }
    }
    if ($removed) {
        $message = "В исходниках отсутствуют объекты базы: $($removed -join ', ')."
        if (!$AllowObjectRemoval) { throw "$message Импорт остановлен." }
        Write-Warning $message
    }
    foreach ($file in (Get-ChildItem -LiteralPath $Source -File -Recurse -Filter '*.xml')) {
        $xml = [Xml.XmlDocument]::new()
        $xml.XmlResolver = $null
        $xml.Load($file.FullName)
    }
    foreach ($node in $next.ChildObjects.ChildNodes) {
        $kind = $node.LocalName
        $folder = if ($kind -eq 'FilterCriterion') { 'FilterCriteria' } else { $kind + 's' }
        $file = Join-Path $Source "$folder/$($node.InnerText).xml"
        $obj = ([xml](Get-Content -LiteralPath $file -Raw)).MetaDataObject.FirstChild
        if ($obj.LocalName -cne $kind -or $obj.Properties.Name -cne $node.InnerText) {
            throw "Описание объекта не соответствует Configuration.xml в $file"
        }
    }
}
