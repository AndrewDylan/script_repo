# Get-CriticalSystemEvents.ps1
# Retrieves recent Critical-level events from the System event log
# Default range: last 3 days (modifiable in $DaysBack)

param(
    [int]$DaysBack = 3
)

Write-Host "Collecting Critical System events from the last $DaysBack days..." -ForegroundColor Cyan

$start = (Get-Date).AddDays(-$DaysBack)

$events = Get-WinEvent -FilterHashtable @{
    LogName = 'Application'
    Level   = 3   # Critical
    StartTime = $start
} | Select-Object TimeCreated, Id, LevelDisplayName, ProviderName, Message

if ($events.Count -eq 0) {
    Write-Host "No Critical System events found in the past $DaysBack days." -ForegroundColor Yellow
} else {
    Write-Host "Found $($events.Count) Critical System events:" -ForegroundColor Green
    $events | Format-Table -AutoSize
}

# Optional: Export to CSV
# $events | Export-Csv -Path "$env:USERPROFILE\Desktop\CriticalSystemEvents.csv" -NoTypeInformation