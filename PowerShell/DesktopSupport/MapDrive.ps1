#Computer must be on network and signed into by the intended user.
#Must pass the computer name and path of the net use command file.
#Example .\MapDrive.ps1 -ComputerName '<computer>' -CMDPath '<Filepath>'
param(
    [string]$ComputerName,
    [string]$CMDPath
)

#Gets the username of the current logged in user.
$TargetUser = (Get-WmiObject -Class Win32_ComputerSystem -ComputerName $ComputerName).UserName

# Command to map the drive
$Action = Get-Content -Path $CMDPath

#Verify that the current signed in user is the intended target for the mapped drive.
$ConfirmUser = Read-Host "Please confirm $TargetUser is the intended target for the mapped drive. (Y/N)"

#Will continue to prompts for Y/N until the correct input is put in.
$Continue = 1
While($Continue) {
    $ConfirmUser = Read-Host "Please confirm $TargetUser is the intended target for the mapped drive. (Y/N)"
    if($ConfirmUser -eq 'Y') {
        # Create the task to run as the logged-in user
        Invoke-Command -ComputerName $ComputerName -ScriptBlock {
            param($Action, $TargetUser)
            $Time = (Get-Date).AddMinutes(1).ToString("HH:mm:ss")
            schtasks /create /tn "MapDrive" /tr "$Action" /sc once /st $Time /ru $TargetUser /f
        } -ArgumentList $Action, $TargetUser
        $Continue = 0
    } elseif($ConfirmUser -eq 'N') {
        Write-Host "Ending Command"
        $Continue = 0
    } else {
        Write-Host "Please enter 'Y' for Yes or 'N' for No!"
    }
}

