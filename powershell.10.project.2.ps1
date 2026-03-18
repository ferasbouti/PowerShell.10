# system inventory report to gather basic information about the os and hardware
write-host "--- gathering system report ---" -foregroundcolor cyan 
$os = Get-CimInstance Win32_Operating_System

$cs = Get-CimInstance Win32_ComputerSystem

[PSCustomobject]@{
    computername = $oc.CSname 
    OS_version = $os.caption
    lastbootup = $os.lastbootup
    totalram_gb = [math]::round($cs.totalphysicalmemory / 1gb, 2)
    currentuser = $cs.username
}

Write-Host " report complete!" -ForegroundColor Green