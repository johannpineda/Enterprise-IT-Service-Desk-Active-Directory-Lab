Import-Module ActiveDirectory

$FirstName = Read-Host "First Name"
$LastName = Read-Host "Last Name"
$Department = Read-Host "Department"

$Username = "$($FirstName.Substring(0,1))$LastName"

New-ADUser `
-Name "$FirstName $LastName" `
-GivenName $FirstName `
-Surname $LastName `
-SamAccountName $Username `
-UserPrincipalName "$Username@corp.local" `
-Department $Department `
-Enabled $true `
-AccountPassword (ConvertTo-SecureString "P@ssw0rd123!" -AsPlainText -Force)

Write-Host "User created successfully."