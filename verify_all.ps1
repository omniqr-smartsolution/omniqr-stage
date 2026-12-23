$ErrorActionPreference = "Stop"
$ExecUrl = "https://script.google.com/macros/s/AKfycbyabBdfpqwRRAARmYahTKlVruJLJ28HdTIEzuIb9CObVbJFhqfRcQ70baQ25Zq2nDYQ/exec"
$Tags = @("OMN-KID-005", "OMN-MED-001", "OMN-VEH-005")
$Pages = @("index.html","activate.html","login.html","dashboard.html","alert.html","card.html","review.html")

if ([string]::IsNullOrWhiteSpace($ExecUrl) -or -not ([uri]::TryCreate($ExecUrl, [UriKind]::Absolute, [ref]$null))) {
  throw "INVALID_EXEC_URL: Check `$ExecUrl in verify_all.ps1"
}

Write-Host "=== 1. LOCAL CONFIG & SCRIPT PATH AUDIT ===" -ForegroundColor Cyan
$existingPages = $Pages | Where-Object { Test-Path $_ }
if ($existingPages.Count -gt 0) {
  Select-String -Path $existingPages -Pattern 'config\.js|API_URL|OmniQRConfig|OMNIQR_CONFIG|omniqr_session_token' |
    Select-Object Path, LineNumber, Line | Format-Table -AutoSize
}

Write-Host "=== 2. BACKEND HEALTH CHECK ===" -ForegroundColor Cyan
$healthUri = "$ExecUrl`?action=health"
$health = Invoke-RestMethod -Uri $healthUri -Method Get
$health | ConvertTo-Json -Depth 5
if (-not $health.ok) { throw "HEALTH_CHECK_FAILED" }

Write-Host "=== 3. TAG LOOKUP CHECKS ===" -ForegroundColor Cyan
$lookupRows = foreach ($t in $Tags) {
  $r = Invoke-RestMethod -Uri "$ExecUrl`?tag=$t" -Method Get
  [PSCustomObject]@{
    tag         = $t
    ok          = $r.ok
    found       = $r.found
    status      = $r.status
    ownerMasked = $r.ownerMasked
  }
}
$lookupRows | Format-Table -AutoSize

Write-Host "=== 4. POST ROUTER WIRING CHECK (NO WRITE) ===" -ForegroundColor Cyan
$body = @{ action = "activate_tag"; tag = "OMN-MED-001"; category = "MED"; consent = $false } | ConvertTo-Json
$postRes = Invoke-RestMethod -Uri $ExecUrl -Method Post -ContentType "text/plain;charset=utf-8" -Body $body
$postRes | ConvertTo-Json -Depth 5
if ($postRes.error -eq "UNKNOWN_ACTION") { throw "ROUTER_STILL_UNKNOWN_ACTION" }

Write-Host "ALL AUTOMATED CHECKS PASSED" -ForegroundColor Green