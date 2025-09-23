param(
    [string[]]$Roots = @(
        "d:\astacala_rescue_mobile\astacala_rescue_mobile",
        "d:\astacala_rescue_mobile\astacala_backend",
        "d:\astacala_rescue_mobile\astacala_resque-main"
    ),
    [string[]]$Extensions = @('.md', '.php', '.txt', '.dart'),
    [switch]$DryRun,
    [string]$LogPath = "d:\astacala_rescue_mobile\astacala_rescue_mobile\documentation\02_development_logs\$(Get-Date -Format 'yyyy-MM-dd')_zero_byte_files.txt"
)

$ErrorActionPreference = 'Stop'

# Exclusions and placeholders
$excludeRegex = '(\\|/)vendor(\\|/)|(\\|/)node_modules(\\|/)|(\\|/)build(\\|/)|(\\|/)\.gradle(\\|/)|(\\|/)\.cxx(\\|/)|(\\|/)\.dart_tool(\\|/)|(\\|/)\.idea(\\|/)|(\\|/)\.vscode(\\|/)'
$placeholders = @('.gitkeep', '.keep', '.placeholder', '.empty', '.gitignore', '.gitattributes')

# Determine effective dry-run behavior: default true unless explicitly overridden
$DoDryRun = $true
if ($PSBoundParameters.ContainsKey('DryRun')) {
    # Switch can be passed as -DryRun (true) or -DryRun:$false (false)
    $DoDryRun = [bool]$DryRun
}

if (!(Test-Path (Split-Path -Parent $LogPath))) {
    New-Item -ItemType Directory -Path (Split-Path -Parent $LogPath) | Out-Null
}

$all = Get-ChildItem -Path $Roots -Recurse -File -ErrorAction SilentlyContinue

# Filter by extension, exclusions, and placeholders first
$candidates = $all | Where-Object {
    ($Extensions -contains $_.Extension.ToLower()) -and
    ($_.FullName -notmatch $excludeRegex) -and
    ($placeholders -notcontains $_.Name)
}

# Category 1: Truly zero-length files
$zeroLength = $candidates | Where-Object { $_.Length -eq 0 }

# Category 2: Whitespace-only (zero-content) files: length > 0 but content trims to empty
$whitespaceOnly = @()
foreach ($file in ($candidates | Where-Object { $_.Length -gt 0 })) {
    try {
        # Read as raw to preserve content and avoid array-of-lines
        $content = Get-Content -LiteralPath $file.FullName -Raw -ErrorAction Stop
        if ([string]::IsNullOrWhiteSpace($content)) {
            $whitespaceOnly += $file
        }
    } catch {
        # If we can't read, skip classification; do not treat as whitespace-only
        Write-Verbose "Skipped unreadable file: $($file.FullName) - $($_.Exception.Message)"
    }
}

# Merge targets to act on (delete if not DryRun)
$targets = @()
$targets += $zeroLength
$targets += $whitespaceOnly

# De-duplicate in case of overlap (shouldn't overlap, but safe)
$targets = $targets | Sort-Object -Unique -Property FullName

"ZERO_LENGTH_COUNT=$($zeroLength.Count)" | Tee-Object -FilePath $LogPath -Append | Out-Host
"ZERO_CONTENT_COUNT=$($whitespaceOnly.Count)" | Tee-Object -FilePath $LogPath -Append | Out-Host
"TARGET_COUNT=$($targets.Count)" | Tee-Object -FilePath $LogPath -Append | Out-Host

if ($zeroLength.Count -gt 0) {
    "-- ZERO_LENGTH_FILES --" | Tee-Object -FilePath $LogPath -Append | Out-Host
    $zeroLength | Select-Object -ExpandProperty FullName | Tee-Object -FilePath $LogPath -Append | Out-Host
}
if ($whitespaceOnly.Count -gt 0) {
    "-- ZERO_CONTENT_FILES --" | Tee-Object -FilePath $LogPath -Append | Out-Host
    $whitespaceOnly | Select-Object -ExpandProperty FullName | Tee-Object -FilePath $LogPath -Append | Out-Host
}

if (-not $DoDryRun) {
    $deleted = 0
    $failures = 0
    foreach ($f in $targets) {
        try {
            Remove-Item -LiteralPath $f.FullName -Force -ErrorAction Stop
            $deleted++
        } catch {
            Write-Warning "Failed to delete: $($f.FullName) - $($_.Exception.Message)"
            $failures++
        }
    }
    "DELETED_COUNT=$deleted" | Tee-Object -FilePath $LogPath -Append | Out-Host
    "FAILED_DELETE_COUNT=$failures" | Tee-Object -FilePath $LogPath -Append | Out-Host
    if ($failures -gt 0) {
        exit 2
    } else {
        exit 0
    }
} else {
    "DRY_RUN=true (No files deleted)" | Tee-Object -FilePath $LogPath -Append | Out-Host
    exit 0
}
