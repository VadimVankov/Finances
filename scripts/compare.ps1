#requires -Version 7.2
[CmdletBinding()]
param([string]$ExportDirectory)
. "$PSScriptRoot/common.ps1"

function Get-FileMap([string]$Directory) {
    $files = @{}
    foreach ($item in (Get-ChildItem -LiteralPath $Directory -File -Recurse -Force)) {
        $path = [IO.Path]::GetRelativePath($Directory, $item.FullName).Replace('\', '/')
        $bytes = [IO.File]::ReadAllBytes($item.FullName)
        if ($item.Extension -in '.xml', '.bsl', '.html') {
            # Однобайтовое отображение сохраняет BOM и все байты, кроме CR перед LF.
            $bytes = [Text.Encoding]::Latin1.GetBytes([Text.Encoding]::Latin1.GetString($bytes).Replace("`r`n", "`n"))
        }
        $files[$path] = [Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($bytes))
    }
    return $files
}

if (!$ExportDirectory) { $ExportDirectory = Export-DevConfiguration }
$folder = (Get-Item -LiteralPath $ExportDirectory).FullName
foreach ($dir in $src, $folder) {
    foreach ($name in 'Configuration.xml','ConfigDumpInfo.xml') {
        if (!(Test-Path -LiteralPath (Join-Path $dir $name) -PathType Leaf)) {
            throw "В каталоге $dir отсутствует $name"
        }
    }
}
$source = Get-FileMap $src
$exported = Get-FileMap $folder
$report = [ordered]@{
    ExportDirectory = $folder
    SourceFiles = $source.Count
    ExportFiles = $exported.Count
    OnlyInSource = @($source.Keys | Where-Object { !$exported.ContainsKey($_) } | Sort-Object)
    OnlyInExport = @($exported.Keys | Where-Object { !$source.ContainsKey($_) } | Sort-Object)
    Changed = @($source.Keys | Where-Object { $exported.ContainsKey($_) -and $source[$_] -ne $exported[$_] } | Sort-Object)
}
$reportDir = [IO.Directory]::CreateDirectory((Join-Path $build 'checks'))
$file = Join-Path $reportDir.FullName "compare-$(New-RunId).json"
$report | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath $file -Encoding utf8
[pscustomobject]@{
    SourceFiles = $source.Count
    ExportFiles = $exported.Count
    OnlyInSource = $report.OnlyInSource.Count
    OnlyInExport = $report.OnlyInExport.Count
    Changed = $report.Changed.Count
    ChangedBSL = @($report.Changed | Where-Object { $_ -like '*.bsl' }).Count
    Report = $file
}
