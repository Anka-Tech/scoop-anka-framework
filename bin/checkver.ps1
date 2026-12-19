param(
    [string] $App = '*',
    [switch] $Update
)

$ErrorActionPreference = 'Stop'

$scoopRoot = if ($env:SCOOP) { $env:SCOOP } else { Join-Path $env:USERPROFILE 'scoop' }
$checkver = Join-Path $scoopRoot 'apps\scoop\current\bin\checkver.ps1'
if (-not (Test-Path -LiteralPath $checkver)) {
    throw "Scoop checkver.ps1 not found at $checkver (is Scoop installed? set `$env:SCOOP if it lives elsewhere)"
}

$bucketDir = Join-Path (Split-Path -Parent $PSScriptRoot) 'bucket'

$arguments = @{ App = $App; Dir = $bucketDir }
if ($Update) { $arguments.Update = $true }
& $checkver @arguments
