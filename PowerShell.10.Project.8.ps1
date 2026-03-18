#admin control panel for a central menu to run all your project scripts

Do{
    Clear-Host
    write-host " MSSA PowerShell Project"
    Write-Host "1. system inventory (hardware/os)"
    Write-Host "2. file cleanup (old logs)"
    Write-Host "3. resource hog finder (top RAM)"
    write-host "4. local user audit (security)"
    Write-Host "5. Network Connectivity Teaster"
    Write-Host "6. Service Monitot (with error handling)"
    write-host "7. Exit"

    $Choice = Read-Host "select an option (1-7)"

    switch ($choice) {
        '1' {Write-Host "running system inventory"} #insert script 1 code here
        '2' {write-host "running file cleanup"} #insert script 2 code here
        '3' {Write-Host "running resource finder"} #insert script 3 code here
        '4' {write-host "running user audit"} #insert script 4 audit
        '5' {write-host "running network test"} #inser script 5 code
        '6' {write-host "running server monitor"} #insert script 6 code
        '7' {write-host "exiting, have a great day" start sleep -second 1}
        default {Write-Host "invalid choice, please try again" ; Start-Sleep -Seconds 2}

    }
    if ($Choice -ne '7') { Read-Host "'npress enter to return to menu"}

} until ($Choice -eq '7')