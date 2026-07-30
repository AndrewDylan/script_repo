#Script for backing user data before reimaging. This is assuming OneDrive is connected.

#Get current signed in user via environmental variables.
$user = $env:username

#Gets the current date and creates the backup folder inside the Onedrive Documents folder named Refresh<date>.
$date = Get-Date -Format "MM-dd-yyyy"
$backupLocation = New-Item -Path "C:\Users\$user\OneDrive - State of Indiana\Documents" -Name "Refresh $date" -ItemType "Directory"

#Backup Google bookmarks.
New-Item -Path $backupLocation -Name "Chrome Bookmarks" -ItemType "Directory"
Copy-Item -Path "C:\Users\$user\AppData\Local\Google\Chrome\User Data\Default\Bookmarks" -Destination "$backupLocation\Chrome Bookmarks"
Copy-Item -Path "C:\Users\$user\AppData\Local\Google\Chrome\User Data\Default\Bookmarks.bak" -Destination "$backupLocation\Chrome Bookmarks"

#Backup Edge bookmarks.
New-Item -Path $backupLocation -Name "Edge Bookmarks" -ItemType "Directory"
Copy-Item -Path "C:\Users\$user\AppData\Local\Microsoft\Edge\User Data\Default\Bookmarks" -Destination "$backupLocation\Edge Bookmarks"
Copy-Item -Path "C:\Users\$user\AppData\Local\Microsoft\Edge\User Data\Default\Bookmarks.bak" -Destination "$backupLocation\Edge Bookmarks"

#Backup Outlook Signatures
Copy-Item -Path "C:\Users\$user\AppData\Roaming\Microsoft\Signatures" -Destination $backupLocation -Container -Recurse

#Backup Windows Wallpaper
Copy-Item "C:\Users\ACanter\AppData\Roaming\Microsoft\Windows\Themes\TranscodedWallpaper" -Destination $backupLocation

#Saves a list of installed Software
Get-WmiObject -Class Win32_Product | Format-List -Property Name, Version | Out-File -FilePath "$backupLocation\Installed Software.txt"

#Save a list of network drives
Get-PSDrive | Out-File -FilePath "$backupLocation\NetDrives.txt"