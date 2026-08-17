$root = "C:\Projects\eng_loop\two_routine_gate"
$tokenFile = Join-Path $root "b-token.txt"
$token = [System.Guid]::NewGuid().ToString("N")
Set-Content -Path $tokenFile -Value $token
Write-Output "Bearer token generated and stored in b-token.txt (shown once):"
Write-Output $token
