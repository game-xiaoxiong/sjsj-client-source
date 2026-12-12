<#
.SYNOPSIS
Downloads the latest game SWFs from the server and decompiles them into this repo.

.DESCRIPTION
- Reads game version from http://sjsj-client.wanwan4399.com/www_sjsj/game.html
- Downloads SWFs listed in flashsource/swf-manifest.json (resVersion-aware URLs)
- Decompiles each SWF using FFDec (JPEXS) into a per-module folder under the repo root
- Replaces existing module source folders so the repo matches the latest SWF

Requirements:
- Java (defaults to E:\path\open-jdk-27\temurin-27.0.1.1\bin\java.exe)
- FFDec (auto-downloaded to E:\path\ffdec if missing)

Usage:
  powershell -NoProfile -ExecutionPolicy Bypass -File tools\update-swf-sources.ps1
  powershell -NoProfile -ExecutionPolicy Bypass -File tools\update-swf-sources.ps1 -SkipDownload
  powershell -NoProfile -ExecutionPolicy Bypass -File tools\update-swf-sources.ps1 -SkipDecompile
#>

param(
  [string]$Origin = 'http://sjsj-client.wanwan4399.com',
  [string]$FlashSource = 'V:\labubu\game\maiyatang\ElectronHost\flashsource',
  [string]$RepoRoot = (Split-Path -Parent $PSScriptRoot),
  [string]$JavaExe = 'E:\path\open-jdk-27\temurin-27.0.1.1\bin\java.exe',
  [string]$FfdecJar = 'E:\path\ffdec\app\ffdec.jar',
  [string]$FfdecUrl = 'https://github.com/jindrapetrik/jpexs-decompiler/releases/download/version26.6.0/ffdec_26.6.0.zip',
  [switch]$SkipDownload,
  [switch]$SkipDecompile,
  [switch]$KeepOldModuleDirs
)

$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

function Write-Step([string]$msg) { Write-Host "[*] $msg" -ForegroundColor Cyan }
function Write-Ok([string]$msg)   { Write-Host "[ok] $msg" -ForegroundColor Green }
function Write-Warn([string]$msg) { Write-Host "[!] $msg" -ForegroundColor Yellow }

function Ensure-Ffdec {
  if (Test-Path -LiteralPath $FfdecJar) { Write-Ok "FFDec found: $FfdecJar"; return }
  $ffdecRoot = Split-Path -Parent (Split-Path -Parent $FfdecJar)
  $zipPath = Join-Path $ffdecRoot 'ffdec_26.6.0.zip'
  $appDir = Split-Path -Parent $FfdecJar
  New-Item -ItemType Directory -Force -Path $ffdecRoot | Out-Null
  if (!(Test-Path -LiteralPath $zipPath)) {
    Write-Step "Downloading FFDec to $zipPath"
    Invoke-WebRequest -Uri $FfdecUrl -OutFile $zipPath -UseBasicParsing
  } else {
    Write-Step "FFDec zip already exists: $zipPath"
  }
  if (!(Test-Path -LiteralPath $appDir)) { New-Item -ItemType Directory -Force -Path $appDir | Out-Null }
  $tmpExtract = Join-Path $ffdecRoot 'extract_tmp'
  if (Test-Path -LiteralPath $tmpExtract) { Remove-Item -LiteralPath $tmpExtract -Recurse -Force }
  Expand-Archive -LiteralPath $zipPath -DestinationPath $tmpExtract -Force
  $items = @(Get-ChildItem -LiteralPath $tmpExtract)
  if ($items.Count -eq 1 -and $items[0].PSIsContainer) {
    Copy-Item -Path (Join-Path $items[0].FullName '*') -Destination $appDir -Recurse -Force
  } else {
    Copy-Item -Path (Join-Path $tmpExtract '*') -Destination $appDir -Recurse -Force
  }
  Remove-Item -LiteralPath $tmpExtract -Recurse -Force
  if (!(Test-Path -LiteralPath $FfdecJar)) { throw "FFDec jar not found after extraction: $FfdecJar" }
  Write-Ok "FFDec installed: $FfdecJar"
}

function Get-GameInfo {
  $url = "$Origin/www_sjsj/game.html"
  Write-Step "Fetching game info: $url"
  $resp = Invoke-WebRequest -Uri $url -UseBasicParsing -TimeoutSec 20
  $text = $resp.Content
  $rv = $null; $gv = $null
  if ($text -match "resVersion\s*=\s*'([^']+)'") { $rv = $Matches[1] }
  if ($text -match 'flashvars\.version\s*=\s*"([^"]+)"') { $gv = $Matches[1] }
  if (-not $rv) { throw "Could not parse resVersion from game.html" }
  return @{ resVersion = $rv; gameVersion = $gv }
}

function Read-Manifest([string]$manifestPath) {
  if (!(Test-Path -LiteralPath $manifestPath)) { throw "Manifest not found: $manifestPath" }
  return (Get-Content -LiteralPath $manifestPath -Raw -Encoding UTF8) | ConvertFrom-Json
}

function Key-To-Rel([string]$key) { return ($key -replace '^/www_sjsj/', '') }

function Get-ModuleName([string]$swfFileName) {
  $base = [IO.Path]::GetFileNameWithoutExtension($swfFileName)
  if ($base -match '^(.*)_[0-9a-f]{32}$') { return $Matches[1] }
  if ($base -match '^(.*)_\d+_\d+_\d+_\d+$') { return $Matches[1] }
  return $base
}

function Get-Local-Swf-Path([string]$flashSource, [string]$key, [string]$oldGameVersion, [string]$newGameVersion) {
  $rel = Key-To-Rel $key
  if ($oldGameVersion -and $newGameVersion -and $oldGameVersion -ne $newGameVersion) {
    $oldSuffix = '_' + ($oldGameVersion -replace '\.', '_') + '.swf'
    if ($rel.ToLower().EndsWith($oldSuffix.ToLower())) {
      $rel = $rel.Substring(0, $rel.Length - $oldSuffix.Length) + '_' + ($newGameVersion -replace '\.', '_') + '.swf'
    }
  }
  return Join-Path $flashSource ($rel -replace '/', '\')
}

function Build-Url([string]$key, [string]$resVersion, [bool]$hasV, [string]$originHost) {
  $p = $key
  if ($resVersion) { $p = $key -replace '^/www_sjsj/', "/www_sjsj/$resVersion/" }
  $url = "$originHost$p"
  if ($hasV -and $resVersion) { $url += "?v=$resVersion" }
  return $url
}

function Clear-Directory-Contents([string]$dir) {
  if (!(Test-Path -LiteralPath $dir)) { New-Item -ItemType Directory -Force -Path $dir | Out-Null; return }
  Get-ChildItem -LiteralPath $dir -Force | ForEach-Object {
    Remove-Item -LiteralPath $_.FullName -Recurse -Force -ErrorAction Stop
  }
}

function Download-Swf([string]$url, [string]$outFile, [string]$etag) {
  $dir = Split-Path -Parent $outFile
  if (!(Test-Path -LiteralPath $dir)) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
  $tmp = "$outFile.tmp"
  if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp -Force -ErrorAction SilentlyContinue }

  $headers = @{}
  $useConditional = $false
  if ($etag -and (Test-Path -LiteralPath $outFile)) { $headers['If-None-Match'] = $etag; $useConditional = $true }

  try {
    $args = @{ Uri = $url; UseBasicParsing = $true; TimeoutSec = 30; OutFile = $tmp; PassThru = $true; ErrorAction = 'Stop' }
    if ($headers.Count -gt 0) { $args['Headers'] = $headers }
    $resp = Invoke-WebRequest @args
    if (Test-Path -LiteralPath $outFile) { Remove-Item -LiteralPath $outFile -Force }
    Move-Item -LiteralPath $tmp -Destination $outFile -Force
    $newEtag = $null
    try { $newEtag = $resp.Headers['ETag'] } catch {}
    return @{ status = 'downloaded'; etag = $newEtag; size = (Get-Item -LiteralPath $outFile).Length }
  } catch {
    $statusCode = $null
    try { $statusCode = [int]$_.Exception.Response.StatusCode.value__ } catch { try { $statusCode = [int]$_.Exception.Response.StatusCode } catch {} }
    if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp -Force -ErrorAction SilentlyContinue }
    if ($statusCode -eq 304) { return @{ status = 'not-modified' } }
    if ($useConditional) {
      try {
        $resp2 = Invoke-WebRequest -Uri $url -UseBasicParsing -TimeoutSec 30 -OutFile $tmp -PassThru -ErrorAction Stop
        if (Test-Path -LiteralPath $outFile) { Remove-Item -LiteralPath $outFile -Force }
        Move-Item -LiteralPath $tmp -Destination $outFile -Force
        $newEtag2 = $null
        try { $newEtag2 = $resp2.Headers['ETag'] } catch {}
        return @{ status = 'downloaded'; etag = $newEtag2; size = (Get-Item -LiteralPath $outFile).Length }
      } catch {
        if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp -Force -ErrorAction SilentlyContinue }
        return @{ status = 'error'; error = $_.Exception.Message }
      }
    }
    return @{ status = 'error'; error = $_.Exception.Message }
  }
}

function Decompile-One([string]$javaExe, [string]$ffdecJar, [string]$swfPath, [string]$destDir) {
  if (!(Test-Path -LiteralPath $swfPath)) { return @{ status = 'missing-swf'; swf = $swfPath; dest = $destDir } }

  # Core code SWFs (main/sj_include/sj_code/sj_activity) are stored encrypted:
  # each stored byte = plain byte + key byte (cycling), key = "ilovedg@4399" (see Loading.as _9527).
  # Detect by header: normal SWFs start with FWS/CWS/ZWS; encrypted ones do not.
  $effectiveSwf = $swfPath
  $tmpDecPath = $null
  $hdrStream = [System.IO.File]::OpenRead($swfPath)
  $hdrBuf = New-Object byte[] 3
  [void]$hdrStream.Read($hdrBuf, 0, 3)
  $hdrStream.Close()
  $hdrSig = [System.Text.Encoding]::ASCII.GetString($hdrBuf)
  if ($hdrSig -notin @('FWS','CWS','ZWS')) {
    $keyBytes = [System.Text.Encoding]::ASCII.GetBytes('ilovedg@4399')
    $rawBytes = [System.IO.File]::ReadAllBytes($swfPath)
    $decBytes = New-Object byte[] $rawBytes.Length
    for ($bi = 0; $bi -lt $rawBytes.Length; $bi++) { $decBytes[$bi] = [byte](($rawBytes[$bi] - $keyBytes[$bi % $keyBytes.Length]) -band 0xFF) }
    $decSig = [System.Text.Encoding]::ASCII.GetString($decBytes[0..2])
    if ($decSig -in @('FWS','CWS','ZWS')) {
      $tmpDecPath = Join-Path ([System.IO.Path]::GetTempPath()) ("ffdec_dec_" + [Guid]::NewGuid().ToString('N') + ".swf")
      [System.IO.File]::WriteAllBytes($tmpDecPath, $decBytes)
      $effectiveSwf = $tmpDecPath
    }
  }

  $tmpOut = Join-Path ([System.IO.Path]::GetTempPath()) ("ffdec_export_" + [Guid]::NewGuid().ToString('N'))
  New-Item -ItemType Directory -Force -Path $tmpOut | Out-Null
  try {
    $prevEAP = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    $out = & $javaExe -jar $ffdecJar -export script $tmpOut $effectiveSwf 2>&1
    $exit = $LASTEXITCODE
    $ErrorActionPreference = $prevEAP
    $outText = ($out | Out-String).Trim()
    # FFDec may emit Java warnings to stderr while still exporting successfully; trust exit code + output presence.
    if ($exit -ne 0) { return @{ status = 'error'; swf = $swfPath; dest = $destDir; error = "ffdec exit $exit"; output = $outText } }

    $count = (Get-ChildItem -LiteralPath $tmpOut -Recurse -File -ErrorAction SilentlyContinue | Measure-Object).Count
    if ($count -eq 0) { return @{ status = 'empty'; swf = $swfPath; dest = $destDir; output = $outText } }

    # FFDec exports as <out>/scripts/... . This repo stores modules as <module>/scripts/scripts/...
    # so we place the exported "scripts" folder under <module>/scripts/.
    $moduleScriptsDir = Join-Path $destDir 'scripts'
    if (!(Test-Path -LiteralPath $destDir)) { New-Item -ItemType Directory -Force -Path $destDir | Out-Null }
    if (!(Test-Path -LiteralPath $moduleScriptsDir)) { New-Item -ItemType Directory -Force -Path $moduleScriptsDir | Out-Null }
    Clear-Directory-Contents $moduleScriptsDir
    Copy-Item -Path (Join-Path $tmpOut '*') -Destination $moduleScriptsDir -Recurse -Force
    return @{ status = 'ok'; swf = $swfPath; dest = $destDir; files = $count }
  } finally {
    if (Test-Path -LiteralPath $tmpOut) { Remove-Item -LiteralPath $tmpOut -Recurse -Force -ErrorAction SilentlyContinue }
    if ($tmpDecPath -and (Test-Path -LiteralPath $tmpDecPath)) { Remove-Item -LiteralPath $tmpDecPath -Force -ErrorAction SilentlyContinue }
  }
}

# MAIN
Write-Step "Repo root: $RepoRoot"
Write-Step "Flash source: $FlashSource"
Write-Step "Origin: $Origin"

if (!(Test-Path -LiteralPath $RepoRoot)) { throw "Repo root not found: $RepoRoot" }
if (!(Test-Path -LiteralPath $FlashSource)) { throw "FlashSource not found: $FlashSource" }
if (!(Test-Path -LiteralPath $JavaExe)) { throw "Java not found: $JavaExe (install JDK to E:\path)" }

Ensure-Ffdec

$info = Get-GameInfo
$resVersion = $info.resVersion
$gameVersion = $info.gameVersion
Write-Ok "Remote version: resVersion=$resVersion gameVersion=$gameVersion"

$manifestPath = Join-Path $FlashSource 'swf-manifest.json'
$manifest = Read-Manifest $manifestPath
$oldGameVersion = $manifest.gameVersion

$tasks = @()
foreach ($prop in $manifest.entries.PSObject.Properties) {
  $key = $prop.Name
  $entry = $prop.Value
  $hasV = [bool]$entry.v
  $etag = $entry.etag
  $url = Build-Url -key $key -resVersion $resVersion -hasV $hasV -originHost $Origin
  $outFile = Get-Local-Swf-Path -flashSource $FlashSource -key $key -oldGameVersion $oldGameVersion -newGameVersion $gameVersion
  $name = Split-Path -Leaf $outFile
  $tasks += [pscustomobject]@{ url = $url; outFile = $outFile; etag = $etag; name = $name; key = $key; hasV = $hasV }
}
Write-Step "Manifest entries: $($tasks.Count)"

$downloaded = 0; $uptodate = 0; $errors = @()
if (-not $SkipDownload) {
  Write-Step "Downloading SWFs..."
  $i = 0
  foreach ($t in $tasks) {
    $i++
    $r = Download-Swf -url $t.url -outFile $t.outFile -etag $t.etag
    switch ($r.status) {
      'downloaded' {
        $downloaded++
        Write-Host "  [$i/$($tasks.Count)] downloaded $($t.name)" -ForegroundColor DarkGray
        $entry = $manifest.entries.($t.key)
        if ($null -ne $entry) {
          $entry.url = $t.url
          $entry.rv = $resVersion
          $entry.state = 'ok'
          $entry.lastOk = [DateTimeOffset]::UtcNow.ToUnixTimeMilliseconds()
          if ($r.etag) { $entry.etag = $r.etag }
          if ($r.size) { $entry.size = $r.size }
        }
      }
      'not-modified' {
        $uptodate++
        Write-Host "  [$i/$($tasks.Count)] up-to-date $($t.name)" -ForegroundColor DarkGray
        $entry = $manifest.entries.($t.key)
        if ($null -ne $entry) {
          $entry.state = 'ok'
          $entry.lastOk = [DateTimeOffset]::UtcNow.ToUnixTimeMilliseconds()
          $entry.rv = $resVersion
          $entry.url = $t.url
        }
      }
      default {
        $errors += [pscustomobject]@{ name = $t.name; url = $t.url; error = $r.error }
        Write-Warn "  [$i/$($tasks.Count)] ERROR $($t.name): $($r.error)"
      }
    }
  }
  Write-Ok "Download done. downloaded=$downloaded up-to-date=$uptodate errors=$($errors.Count)"
  if ($errors.Count -gt 0) {
    Write-Warn "Download errors (first 20):"
    $errors | Select-Object -First 20 | ForEach-Object { Write-Warn "  $($_.name): $($_.error)" }
  }
  try {
    $manifest.resVersion = $resVersion
    if ($gameVersion) { $manifest.gameVersion = $gameVersion }
    $now = [DateTimeOffset]::UtcNow.ToUnixTimeMilliseconds()
    $manifest.lastRefresh = [pscustomobject]([ordered]@{
      at = $now; reason = 'manual-script'; ok = ($errors.Count -eq 0); total = $tasks.Count
      downloaded = $downloaded; upToDate = $uptodate; missing = 0; failed = $errors.Count; resVersion = $resVersion
    })
    $manifest.lastThursday = (Get-Date).ToString('yyyy-MM-dd')
    $json = $manifest | ConvertTo-Json -Depth 30
    Set-Content -LiteralPath $manifestPath -Value $json -Encoding UTF8
    Write-Ok "Manifest updated: $manifestPath"
  } catch {
    Write-Warn "Failed to update manifest: $($_.Exception.Message)"
  }
} else {
  Write-Warn "SkipDownload set; using existing SWFs in $FlashSource"
}

if ($SkipDecompile) { Write-Warn "SkipDecompile set; done."; exit 0 }

$swfFiles = @()
$swfFiles += Get-ChildItem -LiteralPath $FlashSource -File -Filter '*.swf' -ErrorAction SilentlyContinue
$moduleResDir = Join-Path $FlashSource 'resource\moduleRes'
if (Test-Path -LiteralPath $moduleResDir) { $swfFiles += Get-ChildItem -LiteralPath $moduleResDir -File -Filter '*.swf' -ErrorAction SilentlyContinue }
$secondLoadingDir = Join-Path $FlashSource 'resource\secondloading'
if (Test-Path -LiteralPath $secondLoadingDir) { $swfFiles += Get-ChildItem -LiteralPath $secondLoadingDir -File -Filter '*.swf' -ErrorAction SilentlyContinue }
$swfFiles = $swfFiles | Sort-Object FullName -Unique
Write-Step "SWF files to decompile: $($swfFiles.Count)"

$ok = 0; $empty = 0; $failed = 0; $idx = 0; $total = $swfFiles.Count
$producedModules = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::OrdinalIgnoreCase)

foreach ($swf in $swfFiles) {
  $idx++
  $name = $swf.Name
  $module = Get-ModuleName $name
  $destDir = Join-Path $RepoRoot $module
  [void]$producedModules.Add($module)
  Write-Host "[$idx/$total] Decompiling $name -> $module" -ForegroundColor Cyan
  $r = Decompile-One -javaExe $JavaExe -ffdecJar $FfdecJar -swfPath $swf.FullName -destDir $destDir
  switch ($r.status) {
    'ok' { $ok++; Write-Host "  ok ($($r.files) files)" -ForegroundColor DarkGreen }
    'empty' { $empty++; Write-Warn "  empty export for $name (dest left unchanged)" }
    'missing-swf' { $failed++; Write-Warn "  missing swf: $($r.swf)" }
    default { $failed++; Write-Warn "  failed: $($r.error)"; if ($r.output) { $r.output | Select-Object -Last 3 | ForEach-Object { Write-Host "    $_" -ForegroundColor DarkGray } } }
  }
}

if (-not $KeepOldModuleDirs) {
  $knownNonModule = @('tools', '.vscode', '.idea', 'lddebug-record')
  $stale = @()
  Get-ChildItem -LiteralPath $RepoRoot -Directory -ErrorAction SilentlyContinue | ForEach-Object {
    $dn = $_.Name
    if ($knownNonModule -contains $dn) { return }
    if (-not $producedModules.Contains($dn)) {
      $hasScripts = Test-Path -LiteralPath (Join-Path $_.FullName 'scripts')
      if ($hasScripts) { $stale += $dn }
    }
  }
  if ($stale.Count -gt 0) {
    Write-Warn "Stale module dirs (no matching SWF in flashsource): $($stale.Count)"
    $stale | Select-Object -First 30 | ForEach-Object { Write-Warn "  $_" }
    Write-Warn "These were NOT deleted automatically. Delete manually if obsolete."
  }
}

Write-Host ""
Write-Ok "Decompile finished. ok=$ok empty=$empty failed=$failed total=$total"
Write-Step "Source output root: $RepoRoot (one folder per SWF module)"
if ($errors.Count -gt 0) { exit 2 }
if ($failed -gt 0) { exit 3 }
exit 0


