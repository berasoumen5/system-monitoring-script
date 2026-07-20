# System Monitoring and Alerting Script

## Overview

This project is a simple Bash shell script that monitors the health of a Linux system. It checks disk usage, memory usage, and displays the top CPU and memory consuming processes. If the disk or memory usage exceeds the defined threshold, the script displays an alert and logs it to a file.

---

## Features

* Monitor disk usage
* Monitor memory usage
* Display top 5 CPU-consuming processes
* Display top 5 memory-consuming processes
* Log alerts with timestamps

---

## Prerequisites

* Linux operating system
* Bash shell
* Git

---

## Project Structure

```text
system-monitoring-script/
├── system_monitor.sh
├── monitor.log
├── .gitignore
└── README.md
```

---

## Usage

1. Clone the repository.

```bash
git clone https://github.com/<your-username>/system-monitoring-script.git
cd system-monitoring-script
```

2. Give execute permission to the script.

```bash
chmod +x system_monitor.sh
```

3. Run the script.

```bash
./system_monitor.sh
```

---

## Thresholds

The default thresholds are:

* Disk Usage: **80%**
* Memory Usage: **80%**

You can change these values in the `system_monitor.sh` file.

---

## Sample Output

```text
========================================
System Monitoring Report
========================================

Disk Usage : 45%
Disk usage is normal.

Memory Usage : 38%
Memory usage is normal.

Top 5 CPU Consuming Processes
...

Top 5 Memory Consuming Processes
...

Monitoring Completed.
```

---

## Alert Log

If a threshold is exceeded, the alert is saved in `monitor.log`.

Example:

```text
Mon Jul 20 12:30:15 IST 2026 : ALERT - Disk usage 85%
```

---

## Commands Used

* `df` – Check disk usage
* `free` – Check memory usage
* `ps` – Display running processes
* `awk` – Extract required information
* `head` – Show top processes
* `date` – Display current date and time

---
