param(
    [Parameter(Mandatory=$true)]
    [string]$Token
)

& "C:\Projects\eng_loop\two_routine_gate\routine-b.ps1" -Token $Token
