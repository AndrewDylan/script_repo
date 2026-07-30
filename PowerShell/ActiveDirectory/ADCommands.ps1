break #Prevent from accidentally running all lines. Just a storage for simple one-liners.
#Gets a list of computer apart of the LetterGenie group that have Windows 11
(Get-ADComputer -SearchBase "OU=Standard,OU=Agencies,DC=state,DC=in,DC=us" -Filter "OperatingSystem -like 'Windows 11 *'" -Property MemberOf | Where-Object MemberOf -like "*DCS LetterGenie Computers*").distinguishedName

#Looks up a computer within AD
Get-ADComputer -Identity "" -Properties *

#Set the Billing code of a PC.
Set-ADComputer -Identity "" -Replace @{departmentNumber =""} -Credential $creds

#Set billing to PCR and DELETEME
Set-ADComputer -Identity "" -Replace @{departmentNumber ="PCR"; company = "DELETEME"} -Credential $creds

#Disable AD Account/Computer
Set-ADComputer -Identity "" -Enabled $false -Credential $creds

#Look up an AD User using the global catalog
Get-ADUser -Identity '' -Server "$($GC.Name):3268"
Get-ADUser -Filter "Name -like '*canter*'" -Server "$($GC.Name):3268"
