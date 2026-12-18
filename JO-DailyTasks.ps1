# Timestamp
Get-Date
# Hostname
$env:COMPUTERNAME
# How long has the system been online
(Get-Date) - (Get-CimInstance Win32_OperatingSystem).LastBootUpTime
# Domain Controller Status
Get-Service NTDS
# DNS service status
Get-Service DNS
# Available disk space
Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3"
#General memory + free on the system
Get-CimInstance Win32_OperatingSystem | Select-Object TotalVisibleMemorySize, FreePhysicalMemory
# Event log errors + Recently created users
Get-WinEvent -FilterHashtable @{LogName='System'; Level=2} -MaxEvents 10
$Date = (Get-Date).AddDays(-90)
Get-ADUser -Filter "whenCreated -ge '$Date'" -Properties whenCreated | Select-Object Name, SamAccountName, whenCreated | Sort-Object whenCreated -Descending
$date
# Locked out accounts
Search-ADAccount -LockedOut | Format-Table Name
# Recently disabled users
Get-ADUser -Filter 'Enabled -eq $false' -Properties whenChanged | Sort-Object whenChanged -Descending | Select-Object -First 5 | Format-Table Name, whenChanged
