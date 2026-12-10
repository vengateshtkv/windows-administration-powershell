
# ==========================================
# IT Administration Portfolio
# Project: System Information Collector
# Author: Vengateshwaran T
# Operating System: Windows 11
# ==========================================

Write-Host "==================================" -ForegroundColor Cyan
Write-Host "     SYSTEM INFORMATION REPORT    " -ForegroundColor Cyan
Write-Host "==================================" -ForegroundColor Cyan

# Computer Information
$Computer = Get-CimInstance Win32_ComputerSystem
$OS = Get-CimInstance Win32_OperatingSystem
$CPU = Get-CimInstance Win32_Processor

Write-Host "`nComputer Name: $($Computer.Name)"
Write-Host "Username: $env:USERNAME"
Write-Host "Windows: $($OS.Caption)"
Write-Host "Windows Version: $($OS.Version)"
Write-Host "Processor: $($CPU.Name)"

# RAM Information
$TotalRAM = [math]::Round($Computer.TotalPhysicalMemory / 1GB, 2)

Write-Host "Installed RAM: $TotalRAM GB"

# System Uptime
$LastBoot = $OS.LastBootUpTime
$Uptime = (Get-Date) - $LastBoot

Write-Host "System Uptime: $($Uptime.Days) Days, $($Uptime.Hours) Hours"

Write-Host "`n==================================" -ForegroundColor Green
Write-Host "       REPORT COMPLETED           " -ForegroundColor Green
Write-Host "==================================" -ForegroundColor Green
