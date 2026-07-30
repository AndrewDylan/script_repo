function Test-ADCredentials {
    param([System.Management.Automation.PSCredential]$credentials)
    Write-Host $credentials
    $username = $credentials.UserName
    $password = $credentials.GetNetworkCredential().Password
    $null -ne (New-Object DirectoryServices.DirectoryEntry "",$username,$password).psbase.name
}
