# file cleanup tool, this script to Identify and remove files older than 30 days
$targetfolder = "C:\temp" #I have to change this to a folder on my PC
$daysback = 30
$currentdate = Get-Date

write-host "searching for files older than $daysback days in $targetFolder..." -ForegroundColor Yellow


#get the files then filter them by last write time and select the properties we want to see

$oldfiles = Get-ChildItem -Path $targetfolder -file | Where-Object { $_.lastwritetime -it $currentdate.AddDays(-$daysback) }

if ($oldFiles) { $oldfiles | Select-Object Name, LastWriteTime,  @{name="age(days)": expression={($currentdate - $_.lastwritetime) .days}} | Out-GridView
Write-Host "found $($oldfiles.count) old files." -ForegroundColor Cyan

#to delete them I have to uncomment the line below
# $oldfiles | remove-item -force -whatif
Write-Host "note: remove-item is commented out for safety" -foregroundcolor Magenta

} else { Write-Host"no old files found" -foregroundcolor Green }
 