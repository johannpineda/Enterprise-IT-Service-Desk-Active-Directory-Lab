Import-Module ActiveDirectory

$Users = Import-Csv ".\users.csv"

foreach ($User in $Users)
{
    New-ADUser `
    -Name "$($User.FirstName) $($User.LastName)" `
    -GivenName $User.FirstName `
    -Surname $User.LastName `
    -SamAccountName $User.Username `
    -Department $User.Department `
    -Enabled $true `
    -AccountPassword (ConvertTo-SecureString "P@ssw0rd123!" -AsPlainText -Force)
}

Write-Host "Bulk import complete."