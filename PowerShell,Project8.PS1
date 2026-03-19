# Project 8: Disk Cleanup Recommendation Tool
# This script to know What large files are taking up disk space?


param(
    [string]$TargetFolder = "C:\Users",
    [int]$MinSizeMB = 50,
    [string]$ExportPath = "$env:USERPROFILE\Desktop\DiskCleanupReport.csv"
)

$MinSizeBytes = $MinSizeMB * 1MB
$Status = "PASS"

Write-Host "`nStarting Disk Cleanup Scan on: $TargetFolder" -ForegroundColor Yellow
Write-Host "Size threshold: Files larger than $MinSizeMB MB`n"

# --- Scan ---
$Results = Get-ChildItem -Path $TargetFolder -Recurse -File -ErrorAction SilentlyContinue |
    Where-Object { $_.Length -gt $MinSizeBytes } |
    Select-Object FullName,
        @{Name="Size_MB"; Expression={ [math]::Round($_.Length / 1MB, 2) }},
        @{Name="LastModified"; Expression={ $_.LastWriteTime }} |
    Sort-Object Size_MB -Descending

# --- Status Classification ---
if (-not $Results) {
    $Status = "FAIL"
    Write-Host "FAIL: No results returned. Check the path and permissions." -ForegroundColor Red
    exit
} elseif ($Results | Where-Object { $_.Size_MB -gt 1000 }) {
    $Status = "WARNING"
}

# --- Summary ---
Write-Host "=== SUMMARY ===" -ForegroundColor Cyan
Write-Host "Status     : $Status"
Write-Host "Path       : $TargetFolder"
Write-Host "Threshold  : $MinSizeMB MB"
Write-Host "Files Found: $($Results.Count)"
Write-Host ""

# --- Output ---
$Results | Format-Table -AutoSize
$Results | Export-Csv -Path $ExportPath -NoTypeInformation
Write-Host "Report saved to: $ExportPath" -ForegroundColor Green
$Results | Out-GridView -Title "Disk Cleanup Recommendations"