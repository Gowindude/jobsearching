$action = New-ScheduledTaskAction -Execute "powershell.exe" -Argument '-ExecutionPolicy Bypass -File "C:\Users\quack\documents\projects\jobsearching\scripts\run_scan_cron.ps1"'

$trigger1 = New-ScheduledTaskTrigger -Once -At (Get-Date -Hour 0 -Minute 7 -Second 0) -RepetitionInterval (New-TimeSpan -Hours 2) -RepetitionDuration (New-TimeSpan -Days 3650)
$trigger2 = New-ScheduledTaskTrigger -AtLogOn
$trigger3 = New-ScheduledTaskTrigger -AtStartup

$settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -StartWhenAvailable

Unregister-ScheduledTask -TaskName "JobsearchingInternScan" -Confirm:$false -ErrorAction SilentlyContinue

Register-ScheduledTask -TaskName "JobsearchingInternScan" -Action $action -Trigger @($trigger1, $trigger2, $trigger3) -Settings $settings -RunLevel Limited

Write-Host "Task registered. Current state:"
schtasks /query /tn "JobsearchingInternScan" /v /fo list
