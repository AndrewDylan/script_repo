#Script to set billing code to PCR and company to DELETEME. Then disable to account in AD.

#Personal module used to test AD sign on credentials. Keeps me from accidentally locking my acount.......
Import-Module '.\Modules\PersonalFunction.psm1'

#Get the list of computers to be removed from RemoveComputers.txt
$computers = Get-Content .\DataFiles\ComputersToDisable.txt
#Get the elevated credentials for AD.
$creds = Get-Credential

if (Test-ADCredentials -credentials $creds){
    foreach ($computer in $computers) {
        #Set billing code to PCR and DELETEME.
        Set-ADComputer -Identity $computer -Replace @{departmentNumber ="PCR"; company = "DELETEME"} -Credential $creds
        #Disables the AD account.
        Set-ADComputer -Identity $computer -Enabled $false -Credential $creds
    }

    foreach ($computer in $computers) {
        #Look up each computer to verify billing is set to PCR and is disabled
        Get-ADComputer -Identity $computer -Property departmentNumber, company
    }
} else {Write-Host "Logon Failed"}