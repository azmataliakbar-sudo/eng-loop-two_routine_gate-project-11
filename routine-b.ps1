param(
    [Parameter(Mandatory=$true)]
    [string]$Token
)

$root = "C:\Projects\eng_loop\two_routine_gate"
$tokenFile = Join-Path $root "b-token.txt"
$doneFile = Join-Path $root "task-done.txt"
$startedAt = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
$now = $startedAt

# Verify bearer token (shown once, stored in gitignored file).
$expectedToken = ""
if (Test-Path $tokenFile) {
    $expectedToken = (Get-Content $tokenFile).Trim()
}

if ($Token -ne $expectedToken) {
    $result = "FAILED: invalid bearer token"
    $verdict = "FAIL"
} else {
    # Routine B: perform the follow-up action (approved).
    $branch = "claude/approved"
    git checkout -B $branch 2>&1 | Out-Null
    $approval = "# Approved Summary`n`n- Human approved the draft.`n"
    Set-Content -Path "approved-summary.md" -Value $approval
    git add approved-summary.md
    git commit -m "approved by human, executed by Routine B" 2>&1 | Out-Null
    $result = "SUCCESS: approved-summary.md written on branch '$branch'"
    $verdict = "SUCCESS"
}

$transcript = @(
    "Run started: $startedAt"
    "Routine: B (executor)"
    "Token provided: $Token"
    "Result: $result"
) -join "`n"
Set-Content -Path "transcript-b.txt" -Value $transcript

$doneCount = 0
if (Test-Path $doneFile) {
    $doneCount = (Get-Content $doneFile | Where-Object { $_ -match '^DONE-' }).Count
}
$nextDone = $doneCount + 1
"DONE-$nextDone at $now : B-EXEC : $verdict" | Add-Content $doneFile

$summaryCount = (Get-ChildItem -Filter "SUMMARY*.md" -ErrorAction SilentlyContinue).Count
$nextSummary = $summaryCount + 1
$summaryLines = @(
    "Run: $nextSummary"
    "Started: $startedAt"
    "Finished: $now"
    "Routine: B (executor)"
    "Verdict: $verdict"
    "Transcript:"
    (Get-Content "transcript-b.txt" | ForEach-Object { "  $_" })
)
Set-Content -Path "SUMMARY$nextSummary.md" -Value $summaryLines

Write-Output "===== Routine B ====="
if ($verdict -eq "SUCCESS") {
    Write-Host "Verdict: SUCCESS" -ForegroundColor Green
} else {
    Write-Host "Verdict: FAIL" -ForegroundColor Red
}
Write-Output "Wrote task-done.txt -> DONE-$nextDone"
Write-Output "Wrote SUMMARY$nextSummary.md"
Write-Output "======================"
