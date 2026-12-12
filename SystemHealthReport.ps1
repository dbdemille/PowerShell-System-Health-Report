
# Windows System Health & Storage Report
# Author: DeMille Hunt
# Version: 1.0
# Date: December 12, 2026
# Portfolio Project #001
#
# Purpose:
# Automate Windows system information collection,
# process analysis, disk storage reporting, and
# largest desktop file identification.
#
# Output:
# Four individual CSV reports and one consolidated
# HTML report with professional styling.
#
# Environment:
# Developed and tested on Windows 11 Pro
# using Windows PowerShell 5.1.

# Customized system information

$os = Get-CimInstance Win32_OperatingSystem
$computer = Get-CimInstance Win32_ComputerSystem

$SystemInfo = [PSCustomObject]@{
    ComputerName = $computer.Name
    OperatingSystem = $os.Caption
    OSVersion = $os.Version
    TotalRam_GiB = [Math]::Round($computer.TotalPhysicalMemory / 1GB, 2)
    BuildNumber = $os.BuildNumber
    LastBootUpTime = $os.LastBootUpTime
}

$SystemInfo

# Retrieve top five processes by cumulative CPU time

$TopProcesses = Get-Process | Sort-Object CPU -Descending | Select-Object -First 5 ProcessName, ID, CPU

$TopProcesses

# Generate customized disk health report

$FixedDisks = Get-CimInstance -ClassName Win32_LogicalDisk | Where-Object DriveType -EQ 3

$DiskReport = foreach ($disk in $FixedDisks) {
    [PSCustomObject]@{
        Drive = $disk.DeviceID
        TotalGiB = [Math]::Round($disk.Size / 1GB, 2)
        FreeGiB = [Math]::Round($disk.FreeSpace / 1GB, 2)
        FileSystem = $disk.FileSystem
        UsedGiB = [Math]::Round(($disk.Size - $disk.FreeSpace) / 1GB, 2)
        FreePercent = if ($disk.Size -GT 0 -and $null -ne $disk.FreeSpace) {
            [Math]::Round($disk.FreeSpace / $disk.Size * 100, 2)
        } else {
            $null
        }
    }
}

$DiskReport

# Generate customized largest-file report

$DesktopPath = [Environment]::GetFolderPath("Desktop")

$LargestFiles = Get-ChildItem $DesktopPath -Recurse | Where-Object PSIsContainer -EQ $false | Sort-Object Length -Descending | Select-Object -First 5 Name, Length, LastWriteTime, FullName

$LargestFilesReport = foreach ($file in $LargestFiles) {
    [PSCustomObject]@{
        Name = $file.Name
        SizeKiB = [Math]::Round($file.Length / 1KB, 2)
        LastWriteTime = $file.LastWriteTime
        FullName = $file.FullName
    }
}

$LargestFilesReport

# Define destination for CSV reports

$ReportPath = "$Home\SystemHealthReports"

# Create report directory if it does not exist

if (-not (Test-Path -Path $ReportPath)) {
    New-Item -Path $ReportPath -ItemType Directory | Out-Null
}

# Export reports to CSV files

$SystemInfo | Export-Csv -Path "$ReportPath\SystemInformation.csv" -NoTypeInformation

$TopProcesses | Export-Csv -Path "$ReportPath\TopProcesses.csv" -NoTypeInformation

$DiskReport | Export-Csv -Path "$ReportPath\DiskReport.csv" -NoTypeInformation

$LargestFilesReport | Export-Csv -Path "$ReportPath\LargestFilesReport.csv" -NoTypeInformation

# Generate consolidated HTML system health report

$ReportDate = Get-Date

$SystemHTML = $SystemInfo | ConvertTo-Html -Fragment

$ProcessHTML = $TopProcesses | ConvertTo-HTML -Fragment

$DiskHTML = $DiskReport | ConvertTo-HTML -Fragment

$FilesHTML = $LargestFilesReport | ConvertTO-HTML -Fragment

# Assemble the complete HTML report

$HTMLReport = @"
<!DOCTYPE html>
<html>
<head>
    <title>Windows System Health & Storage Report</title>
<style>
    body {
        font-family: Segoe UI, Arial, sans-serif;
        background-color: #0f172a;
        color: #e2e8f0;
        margin: 35px;
    }

    h1 {
        color: #38bdf8;
        border-bottom: 2px solid #38bdf8;
        padding-bottom: 15px;
    }

    h2 {
        color: #38bdf8;
        margin-top: 30px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        background-color: #1e293b;
        margin-bottom: 25px;
    }

    th {
        background-color: #2563eb;
        color: white;
        text-align: left;
        padding: 12px;
    }

    td {
        padding: 12px;
        border-bottom: 1px solid #334155;
    }

    tr:nth-child(even) {
        background-color: #273449;
    }
</style>
</head>
<body>

    <h1>Windows System Health & Storage Report</h1>

<p>Report generated: $ReportDate</p>

    <h2>System Information</h2>
    $SystemHTML

    <h2>Top Five Processes by CPU Time</h2>
    $ProcessHTML

    <h2>Disk Storage Information</h2>
    $DiskHTML

    <h2>Largest Desktop Files</h2>
    $FilesHTML

</body>
</html>
"@
# Save the consolidated HTML report

$HTMLReport | Out-File -FilePath "$ReportPath\SystemHealthReport.html" -Encoding UTF8
