Import-Module ActiveDirectory

$User = Read-Host "Username"

Set-ADAccountPassword `
-Identity $User `
-Reset `
-NewPassword (ConvertTo-SecureString "TempPass123!" -AsPlainText -Force)

Unlock-ADAccount $User

Write-Host "Password reset complete."