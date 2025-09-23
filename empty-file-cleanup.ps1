# Wrapper to invoke the repo's cleanup script from any workspace folder
$script = Join-Path $PSScriptRoot 'tools\cleanup\empty-file-cleanup.ps1'
if (-not (Test-Path $script)) {
    Write-Error "Cleanup script not found at $script"
    exit 1
}
& $script @args
exit $LASTEXITCODE
