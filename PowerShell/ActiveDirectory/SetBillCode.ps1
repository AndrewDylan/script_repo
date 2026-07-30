#Script to set the billing code of a PC.
param(
    [string]$computer,
    [string]$billCode
)

if ($computer -and $billCode) {
    try {
        $creds = Get-Credential
        Set-ADComputer -Identity $computer -Replace @{departmentNumber = $billCode} -Credential $creds -Confirm
    } catch {
        Write-Output ("[ERROR] Unable to change billcode: " + $_.Exception.Message)
    }
} else {
    Write-Host "Please provide both a computer name and bill code"
}