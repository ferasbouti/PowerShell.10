# Project 14: Scheduled Task Audit Tool
# What it answers: What scheduled tasks exist on this machine,
#                  what state are they in, and who do they run as?

param(
    [string]$FilterState = "",
    [string]$ExportPath = "$env:USERPROFILE\Desktop\ScheduledTaskReport.csv"
)

$Status = "PASS"
$Results = @()

Write-Host "`nStarting Scheduled Task Audit..." -ForegroundColor Yellow

# --- Collect and Combine Task Data ---
try {
    $Tasks = Get-ScheduledTask -ErrorAction Stop

    if ($FilterState) { $Tasks = $Tasks | Where-Object { $_.State -eq $FilterState } }

    foreach ($Task in $Tasks) {
        $Info = Get-ScheduledTaskInfo -TaskName $Task.TaskName -TaskPath $Task.TaskPath -ErrorAction SilentlyContinue

        $Results += [PSCustomObject]@{
            TaskName    = $Task.TaskName
            TaskPath    = $Task.TaskPath
            State       = $Task.State
            RunAs       = if ($Task.Principal.UserId) { $Task.Principal.UserId } else { "N/A" }
            LastRunTime = if ($Info) { $Info.LastRunTime } else { "N/A" }
            NextRunTime = if ($Info) { $Info.NextRunTime } else { "N/A" }
        }
    }
} catch {
    Write-Host "FAIL: Could not retrieve tasks. Error: $_" -ForegroundColor Red
    exit
}

# --- Status Classification ---
if ($Results | Where-Object { $_.State -eq "Disabled" }) { $Status = "WARNING" }

# --- Summary ---
Write-Host "`n=== SUMMARY ===" -ForegroundColor Cyan
Write-Host "Status        : $Status"
Write-Host "Total Tasks   : $($Results.Count)"
Write-Host "Disabled Tasks: $(($Results | Where-Object { $_.State -eq 'Disabled' }).Count)"

# --- Output ---
Write-Host "`n=== TASK INVENTORY ===" -ForegroundColor Cyan
$Results | Select-Object TaskName, TaskPath, State, RunAs | Format-Table -AutoSize

Write-Host "=== EXECUTION DETAILS ===" -ForegroundColor Cyan
$Results | Select-Object TaskName, LastRunTime, NextRunTime | Format-Table -AutoSize

# --- Export ---
$Results | Export-Csv -Path $ExportPath -NoTypeInformation
Write-Host "Report saved to: $ExportPath" -ForegroundColor Green