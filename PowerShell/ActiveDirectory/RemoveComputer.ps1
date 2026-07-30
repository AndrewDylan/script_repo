#Remove a computer object from AD
 
 param (
    [string]$computer
 )

 $computer = $computer.Trim()
 
#Get the distinguishedName of the computer. This needed in order to get the computer object itself.
 try {
    $dName = Get-ADComputer -Identity $computer | Select-Object DistinguishedName -ErrorAction Stop
 }
 catch {
    Write-Output ("[ERROR] Unable to get DistinguishedName - " + $_.Exception.Message)
 }

#Get the computers AD Object and then recursively remove it's child objects and the computer object. This is needed since our computer object itself is not a "Leaf" and has children objects. Cannot remove otherwise.
 try {
    Get-ADObject -SearchBase $dName.distinguishedName -Filter * | Remove-ADObject -Recursive -Confirm:$false -Credential Get-Credential
    Write-Output ("Successfully removed PC $computer from AD!")
 }
 catch {
    Write-Output ("[ERROR] Failed to remove PC - " + $_.Exception.Message)
 }