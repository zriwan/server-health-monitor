# Server Health Monitoring Script

## Overview

This project is a Bash-based server health monitoring tool developed as part of a DevOps internship task. The script analyzes the health of a Linux server by checking CPU usage, memory usage, disk usage, network connectivity, failed services, system uptime, and load average. It also provides recommendations based on the collected information.

## Features

* CPU usage monitoring
* Memory usage monitoring
* Disk usage monitoring
* Network connectivity check
* Failed system services detection
* Server health summary
* Automated recommendations
* System uptime display
* Load average monitoring
* Cron job automation for periodic execution

## Technologies Used

* Bash Shell Scripting
* Linux (Ubuntu)
* Cron
* System utilities (`top`, `free`, `df`, `ps`, `systemctl`, `ping`, `uptime`, `awk`, `grep`, `cut`, `sort`, `head`, `du`)

## Project Structure

```
server-health-monitor/
│
├── server_health.sh
├── README.md
└── server_health.log   (generated automatically)
```

## How It Works

The script performs the following checks:

1. Checks CPU utilization.
2. Checks memory utilization.
3. Checks disk usage.
4. Verifies internet connectivity.
5. Detects failed system services.
6. Displays system uptime.
7. Displays system load average.
8. Generates an overall health summary.
9. Prints recommendations if any issues are detected.

## Usage

Make the script executable:

```bash
chmod +x server_health.sh
```

Run the script:

```bash
./server_health.sh
```

## Cron Automation

To run the script automatically every 5 minutes:

```cron
*/5 * * * * /bin/bash /home/zahaib/server_health.sh >> /home/zahaib/server_health.log 2>&1
```

## Sample Output

```
===== CPU HEALTH =====
CPU Usage: 27%
STATUS: HEALTHY

===== MEMORY HEALTH =====
Memory Usage: 17%
STATUS: HEALTHY

===== DISK HEALTH =====
Disk Usage: 7%
STATUS: HEALTHY

===== NETWORK HEALTH =====
Internet Connectivity: OK
STATUS: HEALTHY

===== SERVICE HEALTH =====
No Failed Services Found
STATUS: HEALTHY

OVERALL STATUS: HEALTHY
```

## Commands Used

* `top` – Get CPU statistics
* `free` – Display memory usage
* `df` – Display disk usage
* `ps` – List running processes
* `systemctl` – Check service status
* `ping` – Test network connectivity
* `uptime` – Show uptime and load average
* `awk` – Process and extract text
* `grep` – Filter command output
* `cut` – Extract specific fields
* `du` – Display directory sizes
* `sort` – Sort command output
* `head` – Display top results

## Future Improvements

* Email alerts for critical conditions
* HTML report generation
* Configurable threshold values
* Docker container support
* Monitoring dashboard integration
* Automatic remediation actions

## Author

**Zahaib Bin Rizwan**

Developed as a DevOps internship learning project using Bash scripting and Linux system administration concepts.
