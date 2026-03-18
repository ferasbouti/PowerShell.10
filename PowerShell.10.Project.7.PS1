#sevice monitor, check a sevice status with error handling

$servicename = "spooler" 

write-host "checking service status: $servicename" -ForegroundColor Black


#ErrorAction stop forces the script into the 'catch' block if the service isn't found
try{ $service = Get-Service -name $servicename -ErrorAction Stop

if { ($service.status -eq 'running') 
write-host "success: the $($service.DisplayName) is currently running." -ForegroundColor Green
}
else { Write-Host "Warning: the $($service.DisplayName) is $($service.status)." -ForegroundColor DarkRed } #you could add 'start-servicename' here to automate a fix
}
catch { write-host "Error: could not find a service named '$servicename'." -ForegroundColor DarkMagenta
write-host "Technical details: $($_.exception.message)" -ForegroundColor Gray}

Write-Host " Monitioring Task Finished"