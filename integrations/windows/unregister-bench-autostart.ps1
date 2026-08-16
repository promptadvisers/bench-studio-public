$taskName = 'BenchStudioApi'

$task = Get-ScheduledTask -TaskName $taskName -ErrorAction SilentlyContinue
if ($null -eq $task) {
    Write-Host "Scheduled Task '$taskName' does not exist; nothing to remove."
}
else {
    Unregister-ScheduledTask -TaskName $taskName -Confirm:$false
    Write-Host "Unregistered Scheduled Task: $taskName"
}
