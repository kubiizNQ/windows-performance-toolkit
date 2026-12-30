Write-Host "=============================="
Write-Host " DISK STORAGE MONITOR"
Write-Host "=============================="

Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" |
ForEach-Object {
    $total = [math]::Round($_.Size / 1GB, 2)
    $free = [math]::Round($_.FreeSpace / 1GB, 2)
    $used = [math]::Round($total - $free, 2)
    $percentage = [math]::Round(($used / $total) * 100, 1)

    Write-Host "`nDrive: $($_.DeviceID)"
    Write-Host "Total: $total GB"
    Write-Host "Used: $used GB"
    Write-Host "Free: $free GB"
    Write-Host "Usage: $percentage%"
}
