
# Define the path to your machine list
$machineList = ".\DataFiles\OSVersion.txt"
# Output file for results
$logFile = "OS_Build_Report_$(Get-Date -Format 'yyyy-MM-dd_HH-mm-ss').txt"
"OS Build Report - $(Get-Date)" | Out-File $logFile
"----------------------------------------" | Out-File $logFile -Append
# Read each machine name and query OS build
Get-Content $machineList | ForEach-Object {
    $computer = $_.Trim()
    if ($computer -ne "") {
        Write-Host "Checking $computer..."
        try {
            $os = Invoke-Command -ComputerName $computer -ScriptBlock {Get-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\"} | Select-Object -Property LCUVer
            $build = $os.LCUVer
            "$computer - Build Number: $build" | Out-File $logFile -Append
        } catch {
            "$computer - ERROR: $_" | Out-File $logFile -Append
        }
    }
}
Write-Host "✅ Report saved to $logFile"
