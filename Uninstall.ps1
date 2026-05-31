# Remove the scheduled task
Unregister-ScheduledTask -TaskName "HayabusHackTool" -Confirm:$false

# Remove install folder
Remove-Item -Recurse -Force "c:\Program Files\HayabusHackTool"
