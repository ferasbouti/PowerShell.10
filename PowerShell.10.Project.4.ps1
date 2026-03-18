#script 3: Resource hog Finder, to identify the top 10 processes consuming the most memory 

Write-Host "checking for memory-hungery process" -ForegroundColor Yellow

$topproccess = Get-Process | sort-object -Property ws -Descending | Select-Object -First 10 -Property Name, @{name="ID"; expression={[math]::round($_.ws/ 1mb, 2)}}

$topproccess | format-table -AutoSize
write-host "check complete. Review the list above for high usage." -ForegroundColor Blue
