if (Test-Path "task-done.txt") { Remove-Item "task-done.txt" }
if (Test-Path "transcript-a.txt") { Remove-Item "transcript-a.txt" }
if (Test-Path "transcript-b.txt") { Remove-Item "transcript-b.txt" }
if (Test-Path "draft-summary.md") { Remove-Item "draft-summary.md" }
if (Test-Path "approved-summary.md") { Remove-Item "approved-summary.md" }
Get-ChildItem -Filter "SUMMARY*.md" -ErrorAction SilentlyContinue | Remove-Item
Write-Output "Reset two_routine_gate."
