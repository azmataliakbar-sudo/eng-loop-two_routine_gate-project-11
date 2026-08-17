param(
    [switch]$AutoApprove
)

$root = "C:\Projects\eng_loop\two_routine_gate"

Write-Host "===== Two-Routine Gate =====" -ForegroundColor DarkCyan

# Step 1: Generate the bearer token (shown once).
Write-Host ""
Write-Host "[1/4] Generating bearer token..." -ForegroundColor Yellow
& "$root\generate-token.ps1" | Tee-Object -Variable genOut
$token = ($genOut | Select-Object -Last 1).Trim()
Write-Host "Token captured: $token"

# Step 2: Run Routine A (drafter).
Write-Host ""
Write-Host "[2/4] Running Routine A (draft)..." -ForegroundColor Yellow
& "$root\routine-a.ps1"

# Step 3: Human gate — review the draft.
Write-Host ""
Write-Host "[3/4] Human gate: review the draft." -ForegroundColor Yellow
Write-Host "----------------------------------------"
if (Test-Path "$root\draft-summary.md") {
    Get-Content "$root\draft-summary.md"
} else {
    Write-Host "(no draft found)"
}
Write-Host "----------------------------------------"

if ($AutoApprove) {
    Write-Host ""
    Write-Host "AUTO-APPROVE: skipping human review." -ForegroundColor Magenta
    $approve = "y"
} else {
    Write-Host ""
    $approve = Read-Host "Approve and fire Routine B? (y/n)"
}

if ($approve -ne "y") {
    Write-Host ""
    Write-Host "Rejected. Routine B was NOT fired." -ForegroundColor Red
    Write-Host "The gate held: B only runs when you approve." -ForegroundColor Red
    exit 0
}

# Step 4: Fire Routine B with the token.
Write-Host ""
Write-Host "[4/4] Firing Routine B with token..." -ForegroundColor Yellow
& "$root\fire-b.ps1" -Token $token

Write-Host ""
Write-Host "===== Gate complete =====" -ForegroundColor Green
