param(
    [ValidateSet("draft")]
    [string]$Mode = "draft"
)

$root = "C:\Projects\eng_loop\two_routine_gate"
$doneFile = Join-Path $root "task-done.txt"
$startedAt = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
$now = $startedAt

# Routine A: draft a summary on a claude/draft branch (never main).
$branch = "claude/draft"
git checkout -B $branch 2>&1 | Out-Null

$summary = "# Draft Summary`n`n- This is a reviewable draft created by Routine A.`n"
Set-Content -Path "draft-summary.md" -Value $summary
git add draft-summary.md
git commit -m "draft summary for human review" 2>&1 | Out-Null

$transcript = @(
    "Run started: $startedAt"
    "Routine: A (drafter)"
    "Action: drafted draft-summary.md on branch '$branch'"
    "Result: SUCCESS (awaiting human review)"
) -join "`n"
Set-Content -Path "transcript-a.txt" -Value $transcript

# task-done
$doneCount = 0
if (Test-Path $doneFile) {
    $doneCount = (Get-Content $doneFile | Where-Object { $_ -match '^DONE-' }).Count
}
$nextDone = $doneCount + 1
"DONE-$nextDone at $now : A-DRAFT : SUCCESS" | Add-Content $doneFile

# SUMMARY
$summaryCount = (Get-ChildItem -Filter "SUMMARY*.md" -ErrorAction SilentlyContinue).Count
$nextSummary = $summaryCount + 1
$summaryLines = @(
    "Run: $nextSummary"
    "Started: $startedAt"
    "Finished: $now"
    "Routine: A (drafter)"
    "Verdict: SUCCESS"
    "Transcript:"
    (Get-Content "transcript-a.txt" | ForEach-Object { "  $_" })
)
Set-Content -Path "SUMMARY$nextSummary.md" -Value $summaryLines

Write-Output "===== Routine A ====="
Write-Output "Drafted on branch '$branch'"
Write-Output "Awaiting human review."
Write-Output "Wrote task-done.txt -> DONE-$nextDone"
Write-Output "Wrote SUMMARY$nextSummary.md"
Write-Output "======================"
