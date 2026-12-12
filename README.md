# Windows System Health & Storage Report

**Portfolio Project #001 | Version 1.0 | December 12, 2026**

## Project Overview

A PowerShell automation project designed to streamline Windows system information collection, process analysis, disk storage reporting, and large-file identification.

This project demonstrates practical automation and reporting skills applicable to systems administration, endpoint management, and IT operations.
## Project Demonstration

### Consolidated HTML Report

The following screenshot demonstrates the automated system health and storage report generated in my personal Windows 11 virtual lab.

![Windows System Health and Storage Report](SystemHealthReport-Redacted.png)

### PowerShell Script Execution

[View PowerShell execution screenshot](PowerShell-Execution-Redacted.png)

Screenshots have been redacted to protect personal information.


## Key Features

- Collects Windows operating system and hardware information.
- Identifies the top five processes by cumulative CPU time.
- Reports fixed disk capacity, used space, free space, and free space percentage.
- Recursively identifies up to five of the largest files within the user's desktop directory.
- Automatically creates a report destination directory.
- Exports four individual CSV reports.
- Generates a consolidated HTML report with CSS styling and a dynamic generation timestamp.

## Technical Skills Demonstrated

- Windows PowerShell 5.1
- CIM-based system information retrieval
- PowerShell pipelines and variables
- Data filtering, sorting, and selection
- PSCustomObject creation
- Foreach loops and conditional logic
- Storage calculations and unit conversions
- Recursive file discovery
- CSV and HTML report generation
- Troubleshooting and functional validation
- GitHub version control

## Development Environment

- Windows 11 Pro
- Windows PowerShell 5.1
- VMware Fusion
- Personal Windows virtual lab

## How to Run

1. Download SystemHealthReport.ps1.
2. Open Windows PowerShell.
3. Navigate to the directory containing the script.
4. Execute the following command:

```powershell
.\SystemHealthReport.ps1
```

Follow your organization's execution policy and security requirements when running scripts.

## Generated Reports

The script creates a SystemHealthReports directory within the current user's home directory.

| File | Description |
| --- | --- |
| SystemInformation.csv | Operating system and hardware information |
| TopProcesses.csv | Top five processes by cumulative CPU time |
| DiskReport.csv | Fixed disk storage information |
| LargestFilesReport.csv | Largest desktop files |
| SystemHealthReport.html | Consolidated system health and storage report |

## Important Notes

- CPU values represent cumulative processor time in seconds, not real-time CPU utilization percentages.
- Storage measurements are expressed in GiB and KiB.
- Reports represent a snapshot of system information at execution time.
- Existing reports with the same filenames are overwritten when the script runs again.
- Generated reports may contain computer names, usernames, and full file paths. Review and sanitize reports before sharing.
- The script has been tested in a personal Windows 11 Pro virtual lab. Additional error handling and broader environment testing are future enhancements.

## Project Purpose

This project was developed through hands-on PowerShell learning, guided exercises, troubleshooting, and iterative testing, with AI-assisted instruction and HTML/CSS development.

The objective was to strengthen practical automation skills and demonstrate how PowerShell can support routine IT administration and endpoint reporting.

## Author

**DeMille Hunt**

CompTIA Security+ Certified

Enterprise IT Professional | Broadcast IT Specialist

## Version

1.0 — December 12, 2026
