Import-Module '.\Modules\PersonalFunction.psm1'

$computers = Import-Csv .\DataFiles\UpdateComputer.csv
$billCode = ''

#Get the elevated credentials for AD.
$creds = Get-Credential
if (Test-ADCredentials -credentials $creds) {
    foreach ($pc in $computers) {
        $computer = $pc.Computer

        #Update the billCode if it has changed
        if (-not [string]::IsNullOrWhiteSpace($pc.Billing)) {
            $billCode = $pc.Billing
        }

        if ($computer -and $billCode) {
            Write-Host "Setting billing code for computer $computer to $billCode!"
            Set-ADComputer -Identity $computer -Replace @{departmentNumber = $billCode} -Credential $creds
        } else {
            Write-Host "Please provide both a computer name and bill code"
        }
    }
} else {Write-Host "Logon Failed"}

foreach ($pc in $computers) {
    Get-ADComputer -Identity $pc.Computer -Property departmentNumber, company
}
