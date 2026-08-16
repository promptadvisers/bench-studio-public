param(
    [int]$Port = 8787
)

$ErrorActionPreference = 'Stop'
$taskName = 'BenchStudioApi'
$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path

try {
    $nodePath = (Get-Command node -ErrorAction Stop).Source
}
catch {
    throw 'Node.js was not found on PATH. Install Node.js or add node to PATH, then run this script again.'
}

$escapedNodePath = $nodePath.Replace("'", "''")
$serverCommand = "`$env:PORT=$Port; & '$escapedNodePath' server/server.mjs"
$actionArguments = '-NoProfile -WindowStyle Hidden -Command "{0}"' -f $serverCommand

$action = New-ScheduledTaskAction `
    -Execute 'powershell.exe' `
    -Argument $actionArguments `
    -WorkingDirectory $repoRoot
$trigger = New-ScheduledTaskTrigger -AtLogOn -User $env:USERNAME
$settings = New-ScheduledTaskSettingsSet `
    -AllowStartIfOnBatteries `
    -DontStopIfGoingOnBatteries `
    -StartWhenAvailable `
    -ExecutionTimeLimit ([TimeSpan]::Zero)

Register-ScheduledTask `
    -TaskName $taskName `
    -Action $action `
    -Trigger $trigger `
    -Settings $settings `
    -User $env:USERNAME `
    -RunLevel Limited `
    -Force | Out-Null

Write-Host "Registered Scheduled Task: $taskName (PORT=$Port, repo root: $repoRoot)"
Write-Host 'Verify with: schtasks /query /tn BenchStudioApi'
Write-Host 'Start now with: Start-ScheduledTask -TaskName BenchStudioApi'
