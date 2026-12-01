<#
.SYNOPSIS
  AdmitGraph demo pre-flight: verify the stack, warm every route, and restore
  clean demo state BEFORE you start recording.

.DESCRIPTION
  Verifies:
    1. Postgres / Redis / API / Frontend are up
    2. The demo replay works and the strategy + portfolio populate
    3. Every route the demo visits renders 200 (and warms the Next.js cache)
    4. Flags junk rows in the program catalog

  Run this, then immediately start recording - routes are warm and the
  demo replay is freshly populated.

.NOTES
  ASCII-only on purpose: Windows PowerShell 5.1 reads .ps1 as ANSI unless the
  file has a UTF-8 BOM, so fancy punctuation gets mangled and can break parsing.

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File docs\demo-preflight.ps1
#>
param(
  [string]$ApiBase = "http://localhost:8000",
  [string]$WebBase = "http://localhost:3000",
  # Print the psql statements for junk rows. Off by default: it writes to the DB.
  [switch]$CleanJunk
)

$ErrorActionPreference = "Continue"
$script:pass = 0; $script:fail = 0; $script:warn = 0
function Ok($m)   { Write-Host "  [OK]   $m" -ForegroundColor Green;  $script:pass++ }
function Bad($m)  { Write-Host "  [FAIL] $m" -ForegroundColor Red;    $script:fail++ }
function Warn($m) { Write-Host "  [WARN] $m" -ForegroundColor Yellow; $script:warn++ }
function Sec($m)  { Write-Host ""; Write-Host "== $m ==" -ForegroundColor Cyan }

Sec "1. Stack"
foreach ($p in @(5433, 6379, 8000, 3000)) {
  if (Get-NetTCPConnection -LocalPort $p -State Listen -ErrorAction SilentlyContinue) { Ok "port $p listening" } else { Bad "port $p NOT listening" }
}
try {
  $h = (Invoke-WebRequest "$ApiBase/api/v1/health/ready" -TimeoutSec 10).StatusCode
  if ($h -eq 200) { Ok "/api/v1/health/ready -> 200" } else { Bad "health/ready -> $h" }
} catch { Bad "API not reachable: $($_.Exception.Message)" }

Sec "2. Demo data (guest / anonymous profile)"
try {
  $t = ((Invoke-WebRequest "$ApiBase/api/v1/programs?page_size=100" -TimeoutSec 20).Content | ConvertFrom-Json).total
  if ($t -ge 10) { Ok "$t programs in catalog" } else { Warn "only $t programs (fixture replays 11)" }
} catch { Bad "programs endpoint: $($_.Exception.Message)" }
try {
  $s = ((Invoke-WebRequest "$ApiBase/api/v1/scholarships?page_size=100" -TimeoutSec 20).Content | ConvertFrom-Json).total
  Ok "$s scholarships"
} catch { Bad "scholarships endpoint: $($_.Exception.Message)" }

# Junk detection: a live SerpApi run can leave rows whose institution is a bare
# domain (e.g. www.youtube.com) with a null official_url. These render badly
# on /explore during a recording.
Sec "3. Catalog junk check"
$Junk = @()
try {
  $items = ((Invoke-WebRequest "$ApiBase/api/v1/programs?page_size=100" -TimeoutSec 20).Content | ConvertFrom-Json).items
  foreach ($i in $items) {
    $d = ((Invoke-WebRequest "$ApiBase/api/v1/programs/$($i.id)" -TimeoutSec 20).Content | ConvertFrom-Json)
    if ($d.institution -and -not $d.official_url -and $d.institution -match 'youtube\.com|german-uds\.de') {
      $Junk += $d
      Warn "junk row: '$($d.name)' @ $($d.institution)"
    }
  }
  if ($Junk.Count -eq 0) { Ok "no junk rows detected" }
} catch { Warn "junk check skipped: $($_.Exception.Message)" }

if ($CleanJunk -and $Junk.Count -gt 0) {
  Sec "3b. Junk rows - manual removal"
  Write-Host "  No program-delete endpoint is exposed, so this script will not fake it." -ForegroundColor DarkGray
  Write-Host "  Remove them in psql against the dev DB, for example:" -ForegroundColor DarkGray
  foreach ($d in $Junk) {
    $line = "DELETE FROM programs WHERE id = '" + $d.id + "';"
    Write-Host ("    " + $line + "   " + $d.name) -ForegroundColor DarkYellow
  }
  Write-Host "  (or reset the DB and re-run the demo replay for a clean fixture-only catalog)" -ForegroundColor DarkGray
}

Sec "4. Fresh replay + strategy (register a throwaway user)"
$tok = $null
try {
  $reg = Invoke-WebRequest "$ApiBase/api/v1/auth/register" -Method POST -ContentType "application/json" `
    -Body (@{ email = "preflight_$(Get-Random)@example.com"; password = "DemoPass123!" } | ConvertTo-Json) -TimeoutSec 30
  $tok = ($reg.Content | ConvertFrom-Json).token
  Ok "registered throwaway user"
} catch { Bad "register failed: $($_.Exception.Message)" }

if ($tok) {
  $H = @{ Authorization = "Bearer $tok" }
  try {
    $rid = ((Invoke-WebRequest "$ApiBase/api/v1/research/demo" -Method POST -Headers $H -ContentType "application/json" -Body '{}' -TimeoutSec 60).Content | ConvertFrom-Json).research_plan_id
    Ok "replay queued (run_id=$rid)"
    $deadline = (Get-Date).AddSeconds(90); $st = "TIMEOUT"
    do {
      Start-Sleep -Seconds 3
      $st = ((Invoke-WebRequest "$ApiBase/api/v1/research/runs/$rid" -Headers $H -TimeoutSec 20).Content | ConvertFrom-Json).status
    } while ($st -notin @("SUCCEEDED", "FAILED", "CANCELLED") -and (Get-Date) -lt $deadline)
    if ($st -eq "SUCCEEDED") { Ok "replay SUCCEEDED" } else { Bad "replay ended as $st" }
  } catch { Bad "replay failed: $($_.Exception.Message)" }

  try {
    $sid = ((Invoke-WebRequest "$ApiBase/api/v1/strategies" -Headers $H -TimeoutSec 20).Content | ConvertFrom-Json).items[0].id
    if ($sid) {
      Ok "strategy created ($sid)"
      $pf = ((Invoke-WebRequest "$ApiBase/api/v1/strategies/$sid/portfolio" -Headers $H -TimeoutSec 25).Content | ConvertFrom-Json).items
      Ok "portfolio: $($pf.Count) scored program(s)"
      foreach ($p in $pf) { Write-Host ("        - " + $p.program_name + " | fit " + $p.fit_score + " | risk " + $p.top_risk.severity) -ForegroundColor DarkGray }
      try {
        $body = @{ scenario = "BUDGET_MINUS_25_PERCENT" } | ConvertTo-Json
        $sim = (Invoke-WebRequest "$ApiBase/api/v1/strategies/$sid/simulate" -Method POST -Headers $H -ContentType "application/json" -Body $body -TimeoutSec 30).Content | ConvertFrom-Json
        Ok "simulator works (delta: $($sim.delta.summary))"
      } catch { Bad "simulator: $($_.Exception.Message)" }
    } else { Bad "no strategy created after replay" }
  } catch { Bad "strategy check: $($_.Exception.Message)" }
}

Sec "5. Route warm-up (what the demo visits)"
$Routes = @("/", "/onboarding", "/research", "/explore", "/dashboard",
            "/scholarships", "/visa", "/applications", "/monitor", "/notifications")
foreach ($r in $Routes) {
  try {
    $c = (Invoke-WebRequest "$WebBase$r" -TimeoutSec 90 -MaximumRedirection 5).StatusCode
    if ($c -eq 200) { Ok "$r -> 200 (warm)" } else { Warn "$r -> $c" }
  } catch { Bad "$r -> $($_.Exception.Message)" }
}

Sec "RESULT"
Write-Host ("  pass=" + $script:pass + "  warn=" + $script:warn + "  fail=" + $script:fail)
if ($script:fail -eq 0) {
  Write-Host ""
  Write-Host "  READY TO RECORD. Routes are warm, replay is populated." -ForegroundColor Green
  Write-Host "  Start recording NOW (state degrades as visitors re-run things)." -ForegroundColor DarkGray
} else {
  Write-Host ""
  Write-Host "  NOT READY - fix the FAIL items above before recording." -ForegroundColor Red
}
