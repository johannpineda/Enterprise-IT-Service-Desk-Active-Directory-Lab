Import-Module ActiveDirectory

Search-ADAccount `
-AccountInactive `
-TimeSpan 90.00:00:00 `
-UsersOnly |
Select Name,SamAccountName |
Export-Csv ".\InactiveUsers.csv" -NoTypeInformation

Write-Host "Report generated."