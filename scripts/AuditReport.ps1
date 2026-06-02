$date = Get-Date -Format yyyyMMdd

Get-ADUser -Filter * `
-Properties Department,Enabled |
Select Name,
SamAccountName,
Department,
Enabled |
Export-Csv ".\AuditReport_$date.csv" -NoTypeInformation

Write-Host "Audit report generated."