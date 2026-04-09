# server-stats.sh

A bash script to analyse basic server performance stats on any Linux server.

Project URL: https://roadmap.sh/projects/server-stats

## Features

**Core stats:**
- Total CPU usage
- Total memory usage (free vs used, including percentage)
- Total disk usage (free vs used, including percentage)
- Top 5 processes by CPU usage
- Top 5 processes by memory usage

**Bonus stats:**
- OS version
- Uptime
- Load average
- Network usage
- Number of running processes
- Number of logged-in users
- System time & last reboot time
- Active network connections

## Usage

```bash
chmod +x server-stats.sh
./server-stats.sh
```

## Requirements

- Linux server
- Standard utilities: `bash`, `top`, `free`, `df`, `ps`, `uptime`, `ifconfig`, `netstat`, `who`
