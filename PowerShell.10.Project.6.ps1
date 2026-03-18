#script 5: Multi-host Connectivity tester, to check the status of multitple servers or websites at once

#define an array of hosts to check 
$hoststocheck = @("8.8.8.8", "google.com", "bing.com")

Write-Host "starting network connectivity audit" -ForegroundColor DarkBlue

#2 .loop through each host in the array 
foreach ($hostname in $hoststocheck) { #test-connection with -count 1 is fast for checking "up/down" status"
if (test-connection -ComputerName $hostname -count 1 -quiet) { Write-Host "[up] $hostname is reachable." -ForegroundColor Gray}

else {Write-Host "[down] $hostname is unreachable!" -ForegroundColor Red} }

Write-Host "audit complete"