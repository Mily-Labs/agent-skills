[CmdletBinding()]
param(
    [ValidateSet('studio', 'full')]
    [string]$Collection = 'studio',
    [string]$TargetRoot,
    [switch]$Apply
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $PSScriptRoot
$manifestPath = Join-Path $repoRoot "collections\$Collection.json"
if (-not (Test-Path -LiteralPath $manifestPath -PathType Leaf)) {
    throw "Collection manifest not found: $manifestPath"
}

if (-not $TargetRoot) {
    $codexRoot = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $env:USERPROFILE '.codex' }
    $TargetRoot = Join-Path $codexRoot 'agents'
}

$targetFull = [System.IO.Path]::GetFullPath($TargetRoot)
$targetParent = [System.IO.Path]::GetDirectoryName($targetFull)
if ([string]::IsNullOrWhiteSpace($targetParent)) {
    throw "Invalid target root: $TargetRoot"
}
$codexRootFull = [System.IO.Path]::GetFullPath($targetParent)

$manifest = Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json
$operations = @()
foreach ($entry in $manifest.agents) {
    $source = [System.IO.Path]::GetFullPath((Join-Path $repoRoot ([string]$entry.path)))
    if (-not $source.StartsWith([System.IO.Path]::GetFullPath($repoRoot), [System.StringComparison]::OrdinalIgnoreCase)) {
        throw "Collection path escapes repository root: $($entry.path)"
    }
    if (-not (Test-Path -LiteralPath $source -PathType Leaf)) {
        throw "Agent source not found: $source"
    }
    $actualHash = (Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($actualHash -ne ([string]$entry.sha256).ToLowerInvariant()) {
        throw "Hash mismatch for $($entry.name)"
    }
    $destination = Join-Path $targetFull ([System.IO.Path]::GetFileName($source))
    $state = 'install'
    if (Test-Path -LiteralPath $destination -PathType Leaf) {
        $existingHash = (Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash.ToLowerInvariant()
        $state = if ($existingHash -eq $actualHash) { 'unchanged' } else { 'replace' }
    }
    $operations += [pscustomobject]@{
        name = [string]$entry.name
        source = $source
        destination = $destination
        sha256 = $actualHash
        action = $state
    }
}

$summary = [pscustomobject]@{
    collection = $Collection
    target = $targetFull
    apply = [bool]$Apply
    install = @($operations | Where-Object action -eq 'install').Count
    replace = @($operations | Where-Object action -eq 'replace').Count
    unchanged = @($operations | Where-Object action -eq 'unchanged').Count
    references = @($manifest.references).Count
}
$summary | ConvertTo-Json

if (-not $Apply) {
    $operations | Select-Object name, action, destination | Format-Table -AutoSize
    foreach ($reference in @($manifest.references)) {
        Write-Host "Reference '$($reference.id)': $(@($reference.files).Count) verified files -> $($reference.target)"
    }
    Write-Host 'Dry run only. Re-run with -Apply after reviewing collisions.'
    exit 0
}

New-Item -ItemType Directory -Path $targetFull -Force | Out-Null
$timestamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$backupRoot = Join-Path $targetParent "agents-backup-$timestamp"
$replacements = @($operations | Where-Object action -eq 'replace')
if ($replacements.Count -gt 0) {
    New-Item -ItemType Directory -Path $backupRoot -Force | Out-Null
    foreach ($operation in $replacements) {
        Copy-Item -LiteralPath $operation.destination -Destination (Join-Path $backupRoot ([System.IO.Path]::GetFileName($operation.destination)))
    }
}

foreach ($operation in $operations | Where-Object action -ne 'unchanged') {
    $temporary = "$($operation.destination).mily-installing"
    Copy-Item -LiteralPath $operation.source -Destination $temporary -Force
    $copiedHash = (Get-FileHash -LiteralPath $temporary -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($copiedHash -ne $operation.sha256) {
        Remove-Item -LiteralPath $temporary -Force
        throw "Post-copy hash mismatch for $($operation.name)"
    }
    Move-Item -LiteralPath $temporary -Destination $operation.destination -Force
}

foreach ($reference in @($manifest.references)) {
    $sourceRoot = [System.IO.Path]::GetFullPath((Join-Path $repoRoot ([string]$reference.source)))
    if (-not $sourceRoot.StartsWith([System.IO.Path]::GetFullPath($repoRoot), [System.StringComparison]::OrdinalIgnoreCase)) {
        throw "Reference source escapes repository root: $($reference.source)"
    }
    $referenceTarget = [System.IO.Path]::GetFullPath((Join-Path $codexRootFull ([string]$reference.target)))
    if (-not $referenceTarget.StartsWith($codexRootFull, [System.StringComparison]::OrdinalIgnoreCase)) {
        throw "Reference target escapes Codex root: $($reference.target)"
    }
    $referenceStage = Join-Path $codexRootFull ".mily-reference-$($reference.id)-$timestamp"
    New-Item -ItemType Directory -Path $referenceStage -Force | Out-Null
    foreach ($file in @($reference.files)) {
        $sourceFile = [System.IO.Path]::GetFullPath((Join-Path $sourceRoot ([string]$file.path)))
        if (-not $sourceFile.StartsWith($sourceRoot, [System.StringComparison]::OrdinalIgnoreCase)) {
            throw "Reference file escapes source root: $($file.path)"
        }
        $destinationFile = Join-Path $referenceStage ([string]$file.path)
        New-Item -ItemType Directory -Path ([System.IO.Path]::GetDirectoryName($destinationFile)) -Force | Out-Null
        Copy-Item -LiteralPath $sourceFile -Destination $destinationFile -Force
        $copiedHash = (Get-FileHash -LiteralPath $destinationFile -Algorithm SHA256).Hash.ToLowerInvariant()
        if ($copiedHash -ne ([string]$file.sha256).ToLowerInvariant()) {
            throw "Reference hash mismatch for $($reference.id)/$($file.path)"
        }
    }
    if (Test-Path -LiteralPath $referenceTarget) {
        $referenceBackupRoot = Join-Path $codexRootFull "agent-references-backup-$timestamp"
        New-Item -ItemType Directory -Path $referenceBackupRoot -Force | Out-Null
        Move-Item -LiteralPath $referenceTarget -Destination (Join-Path $referenceBackupRoot ([string]$reference.id))
    }
    New-Item -ItemType Directory -Path ([System.IO.Path]::GetDirectoryName($referenceTarget)) -Force | Out-Null
    Move-Item -LiteralPath $referenceStage -Destination $referenceTarget
}

Write-Host "Installed collection '$Collection' into $targetFull"
if ($replacements.Count -gt 0) {
    Write-Host "Replaced files were backed up to $backupRoot"
}
