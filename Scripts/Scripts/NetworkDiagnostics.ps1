Write-Host "=============================="
Write-Host " NETWORK DIAGNOSTICS"
Write-Host "=============================="

Write-Host "`nInternet connectivity:"
Test-Connection 1.1.1.1 -Count 4

Write-Host "`nDNS resolution:"
Resolve-DnsName google.com

Write-Host "`nNetwork adapters:"
Get-NetAdapter | Format-Table Name, Status, LinkSpeed

Write-Host "`nIP configuration:"
Get-NetIPConfiguration | Format-Table InterfaceAlias, IPv4Address

Write-Host "`nDiagnostics completed."
