Write-Host "=============================="
Write-Host " WINDOWS SYSTEM INFORMATION"
Write-Host "=============================="

$computer = Get-CimInstance Win32_ComputerSystem
$os = Get-CimInstance Win32_OperatingSystem
$cpu = Get-CimInstance Win32_Processor
$gpu = Get-CimInstance Win32_VideoController

Write-Host "`nComputer: $($computer.Name)"
Write-Host "Manufacturer: $($computer.Manufacturer)"
Write-Host "Model: $($computer.Model)"
Write-Host "Operating System: $($os.Caption)"
Write-Host "Windows Version: $($os.Version)"
Write-Host "CPU: $($cpu.Name)"
Write-Host "RAM: $([math]::Round($computer.TotalPhysicalMemory / 1GB, 2)) GB"

Write-Host "`nGPU:"
$gpu | ForEach-Object {
    Write-Host $_.Name
}

Write-Host "`nSystem information collected."
