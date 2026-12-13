# sync_from_workspace.ps1
# Keeps tether-lean current with the author's Lean workspace and figure folder.
# Runs quietly: it only commits when something actually changed.
# It refuses to touch the sources while a Lean or lake process is running,
# so an in-flight build is never fed changing files.

$ErrorActionPreference = 'Continue'
$ws   = 'C:\Users\Admin\Desktop\decode\LeanReceipts\LeanReceipts'
$figs = 'C:\Users\Admin\Desktop\figures'
$repo = 'C:\Users\Admin\Documents\PvNP-thread\tether-lean'
$log  = 'C:\Users\Admin\Documents\PvNP-thread\tether_lean_sync.log'
function Log([string]$m) { Add-Content -Path $log -Value ('[' + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss') + '] ' + $m) }

if (-not (Test-Path $repo)) { Log 'repo missing'; exit 1 }

# do not feed an in-flight build
$busy = Get-Process -Name 'lake','lean' -ErrorAction SilentlyContinue
if ($busy) { Log ('lean/lake running (' + (($busy | ForEach-Object { $_.ProcessName }) -join ',') + '), skipping'); exit 0 }

Set-Location $repo
git pull --rebase --autostash origin main 2>&1 | Out-Null

$leanDir = Join-Path $repo 'LeanReceipts'
$changed = @()

# 1. refresh every module the repo already carries
foreach ($f in (Get-ChildItem $leanDir -Filter '*.lean')) {
  $w = Join-Path $ws $f.Name
  if (Test-Path $w) {
    if ((Get-FileHash $w -Algorithm MD5).Hash -ne (Get-FileHash $f.FullName -Algorithm MD5).Hash) {
      Copy-Item $w $f.FullName -Force
      $changed += ('updated ' + $f.Name)
    }
  }
}

# 2. complete the import closure (new modules the lane now uses)
$seen = @{}; $queue = New-Object System.Collections.Queue
foreach ($f in (Get-ChildItem $leanDir -Filter '*.lean')) { $queue.Enqueue($f.BaseName) }
while ($queue.Count -gt 0) {
  $m = $queue.Dequeue()
  if ($seen.ContainsKey($m)) { continue }
  $seen[$m] = $true
  $p = Join-Path $leanDir ($m + '.lean')
  $w = Join-Path $ws ($m + '.lean')
  $src = if (Test-Path $p) { $p } elseif (Test-Path $w) { $w } else { continue }
  foreach ($line in (Select-String -Path $src -Pattern '^import LeanReceipts\.(.+)$')) {
    $dep = $line.Matches[0].Groups[1].Value.Trim()
    if (-not $seen.ContainsKey($dep)) { $queue.Enqueue($dep) }
  }
}
foreach ($m in $seen.Keys) {
  $p = Join-Path $leanDir ($m + '.lean')
  if (-not (Test-Path $p)) {
    $w = Join-Path $ws ($m + '.lean')
    if (Test-Path $w) { Copy-Item $w $p -Force; $changed += ('added ' + $m) }
  }
}

# 3. figures
$figDir = Join-Path $repo 'figures'
if (Test-Path $figs) {
  Get-ChildItem $figs -File | Where-Object { $_.Extension -in '.svg','.png' } | ForEach-Object {
    $t = Join-Path $figDir $_.Name
    if (-not (Test-Path $t) -or (Get-FileHash $_.FullName -Algorithm MD5).Hash -ne (Get-FileHash $t -Algorithm MD5).Hash) {
      Copy-Item $_.FullName $t -Force
      $changed += ('figure ' + $_.Name)
    }
  }
}

if ($changed.Count -eq 0) { Log 'no change'; exit 0 }

Log ('changed: ' + ($changed -join ', '))
git add -A
$msg = 'Sync from the workspace ' + (Get-Date -Format 'yyyy-MM-dd HH:mm') + ': ' + $changed.Count + ' file(s) - ' + (($changed | Select-Object -First 8) -join ', ') + $(if ($changed.Count -gt 8) { ', ...' } else { '' }) + '.'
git -c user.name='Isaiah Nwukor' -c user.email='isaiahnwu@gmail.com' commit -m $msg 2>&1 | Out-Null
git push origin main 2>&1 | Out-Null
if ($LASTEXITCODE -eq 0) { Log 'pushed' } else { Log 'push failed (retried next beat)' }
exit 0
