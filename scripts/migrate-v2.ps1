param([string]$Source = 'D:\Desarrollo\SistemaPOSJCSV2')
$ErrorActionPreference = 'Stop'
$destination = Split-Path $PSScriptRoot -Parent
$excludedDirectories = @('.git', 'node_modules', 'target', 'dist', 'build', '.idea', '.m2', '.gradle', 'uploads', 'data', 'backups')
$copied = 0
function Copy-VerifiedTree([string]$From, [string]$To) {
    foreach ($item in Get-ChildItem -LiteralPath $From -Force) {
        if ($item.PSIsContainer) {
            if ($item.Name -in $excludedDirectories) { continue }
            if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw "Unexpected link: $($item.FullName)" }
            $target = Join-Path $To $item.Name
            New-Item -ItemType Directory -Path $target -Force | Out-Null
            Copy-VerifiedTree $item.FullName $target
        } else {
            if (($item.Name -like '.env*' -and $item.Name -notlike '*.example') -or
                $item.Name -match '\.(log|dump|backup|pem|key|p12|jks)$' -or $item.Name -like '*.sql.gz') { continue }
            $target = Join-Path $To $item.Name
            if (Test-Path -LiteralPath $target) { throw "Destination already exists: $target" }
            Copy-Item -LiteralPath $item.FullName -Destination $target
            if ((Get-FileHash -LiteralPath $item.FullName).Hash -ne (Get-FileHash -LiteralPath $target).Hash) {
                throw "Hash mismatch: $target"
            }
            $script:copied++
        }
    }
}
foreach ($entry in Get-ChildItem -LiteralPath $Source -Force) {
    if ($entry.Name -eq '.git') { continue }
    $name = switch ($entry.Name) { 'backend' { 'SistemaPOSJCS_backend' } 'frontend' { 'SistemaPOSJCS_frontend' } default { $entry.Name } }
    $target = Join-Path $destination $name
    if ($entry.PSIsContainer) {
        New-Item -ItemType Directory -Path $target -Force | Out-Null
        Copy-VerifiedTree $entry.FullName $target
    } else {
        if (Test-Path -LiteralPath $target) { throw "Destination already exists: $target" }
        Copy-Item -LiteralPath $entry.FullName -Destination $target
        if ((Get-FileHash -LiteralPath $entry.FullName).Hash -ne (Get-FileHash -LiteralPath $target).Hash) { throw "Hash mismatch: $target" }
        $script:copied++
    }
}
Write-Output "Copied and SHA-256 verified $copied files. Source and destination Git metadata preserved."
