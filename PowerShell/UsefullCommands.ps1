#Command to enter a powershell session on a remote PC/Server
Enter-PSSession -ComputerName "COMPUTER NAME"

#Setup PowerShell execution poilicy to bypass for the session. Needs set everytime for new powershell terminal/session.
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force

Invoke-Command -ScriptBlock {}

#Get the value stored inside the clip board
Get-Clipboard

#Get the OS Version of a PC.
Invoke-Command -ComputerName "" -ScriptBlock {Get-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\"} | Select-Object -Property ProductName, LCUVer

#Get Bitlocker driver encryption status
Get-BitLockerVolume

#Will tell if TPM is enabled
Get-TPM

#Provides extensive details about the system
Get-ComputerInfo


Stop-Service -DisplayName "Windows Update" -Force
Remove-Item -Path "C:\Windows\SoftwareDistribution" -Recurse -Force

#Decrypt drive
Disable-BitLocker -MountPoint "C:"

$device = Get-MgDevice -Filter "displayName eq 'BSMVRV3'" | Sort-Object -Property createdDateTime -Descending | Select-Object -First 1

$device_hardware = Get-MgDeviceManagementManagedDevice -ManagedDeviceId $device.Id


$devices = Get-MgDeviceManagementManagedDevice -Filter "deviceName eq 'BSMVRV3'" | Sort-Object -Property LastSyncDateTime -Descending | Select-Object -First 1
