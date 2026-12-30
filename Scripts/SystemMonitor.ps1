Write-Host "=============================="
Write-Host " WINDOWS SYSTEM MONITOR"
Write-Host "=============================="

while ($true) {
    Clear-Host

    $cpu = Get-CimInstance Win32_Processor
    $ram = Get-CimInstance Win32_OperatingSystem

    $totalRAM = [math]::Round($ram.TotalVisibleMemorySize / 1MB, 2)
    $freeRAM = [math]::Round($ram.FreePhysicalMemory / 1MB, 2)
    $usedRAM = [math]::Round($totalRAM - $freeRAM, 2)

    $cpuLoad = $cpu.LoadPercentage

    Write-Host "CPU Usage: $cpuLoad%"
    Write-Host "RAM Used: $usedRAM GB / $totalRAM GB"

    Start-Sleep -Seconds 2
}
