#Script to clear Windows and User temp tiles.

$users = Get-ChildItem -Path "C:\Users"

$ErrorActionPreference = 'SilentlyContinue'

#Go through each user profile and remove the Local temp files. Will need elevated rights
foreach ($user in $users) {
    Get-ChildItem -Path "C:\Users\$user\AppData\Local\Temp\*" | Remove-Item -Recurse
}

#Remove C:\Windows\Temp files.
Remove-Item -Path "C:\Windows\Temp\*" -Recurse

#Remove C:\Windows\SoftwareDistribution temp files. DON'T DO if it has an update to install or needs rolled back 
Remove-Item -Path "C:\Windows\SoftwareDistribution\*" -Force -Recurse -Confirm