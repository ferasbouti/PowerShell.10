#Local user security audit, list local user accounts and their status 

Write-Host "Auditing Local users accounts and their status" -ForegroundColor Green
$users = Get-LocalUser 
$userreport = $users | Select-Object Name, enabled, lastlogon, description
$userReport | Format-Table -AutoSize
$disabledcount = ($users | Where-Object {$_.enabled -eq $fake}).count 

write-host "found $disabledcount disabled account on this sysrem." -ForegroundColor Blue

