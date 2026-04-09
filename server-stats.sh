#!/bin/bash

# Colors
RESET='\033[0m'
BOLD='\033[1m'
CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
WHITE='\033[1;37m'
DIM='\033[2m'

DIVIDER="${DIM}────────────────────────────────────────${RESET}"

section() {
    echo ""
    echo -e "${CYAN}${BOLD}  $1${RESET}"
    echo -e "${DIVIDER}"
}

# Header
echo ""
echo -e "${BLUE}${BOLD}╔════════════════════════════════════════╗${RESET}"
echo -e "${BLUE}${BOLD}║         SERVER STATS REPORT            ║${RESET}"
echo -e "${BLUE}${BOLD}╚════════════════════════════════════════╝${RESET}"

# 1. OS Version
section "1. OS Version"
echo -e "  ${WHITE}$(grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"')${RESET}"

# 2. CPU Usage
section "2. CPU Usage"
cpu=$(top -bn2 | grep '%Cpu' | tail -1 | grep -P '(....|...) id,' | awk '{print 100-$8}')
echo -e "  Usage: ${YELLOW}${BOLD}${cpu}%${RESET}"

# 3. Memory Usage
section "3. Memory Usage"
free -h | awk 'NR==1{printf "  %-12s %-8s %-8s %-8s\n", $1, $2, $3, $4}
               NR==2{printf "  %-12s %-8s %-8s %-8s\n", $1, $2, $3, $4}'

# 4. Memory Usage (%)
section "4. Memory Usage %"
free | awk 'NR==2{printf "  Usage: '"${YELLOW}${BOLD}"'%.2f%%'"${RESET}"'\n", $3*100/$2}'

# 5. Disk Usage
section "5. Disk Usage"
df -h | awk '$NF=="/"{printf "  '"${WHITE}"'%d/%dGB'"${RESET}"' used ('"${YELLOW}"'%s'"${RESET}"')\n", $3, $2, $5}'

# 6. Top 5 Processes by CPU
section "6. Top 5 Processes by CPU"
ps aux --sort=-%cpu | awk 'NR==1{printf "  '"${DIM}"'%-10s %5s %5s %s'"${RESET}"'\n", $1, $3, $4, $11}
                           NR>1 && NR<=6{printf "  %-10s '"${YELLOW}"'%5s%%'"${RESET}"' %5s %s\n", $1, $3, $4, $11}'

# 7. Top 5 Processes by Memory
section "7. Top 5 Processes by Memory"
ps aux --sort=-%mem | awk 'NR==1{printf "  '"${DIM}"'%-10s %5s %5s %s'"${RESET}"'\n", $1, $3, $4, $11}
                           NR>1 && NR<=6{printf "  %-10s %5s '"${MAGENTA}"'%5s%%'"${RESET}"' %s\n", $1, $3, $4, $11}'

# 8. Uptime
section "8. Uptime"
echo -e "  ${GREEN}$(uptime -p)${RESET}"

# 9. Load Average
section "9. Load Average"
load=$(uptime | awk -F'load average: ' '{print $2}')
echo -e "  ${YELLOW}${load}${RESET}"

# 10. Network Usage
section "10. Network Usage"
ifconfig | grep 'RX packets\|TX packets' | awk '{printf "  %-4s %-10s %-4s %-10s %-4s %-10s\n", $1, $2, $3, $4, $5, $6}'

# 11. Running Processes
section "11. Running Processes"
count=$(ps -e | wc -l)
echo -e "  ${WHITE}${count}${RESET} processes running"

# 12. Users Logged In
section "12. Users Logged In"
users=$(who | wc -l)
echo -e "  ${WHITE}${users}${RESET} user(s) logged in"

# 13. System Time
section "13. System Time"
echo -e "  ${GREEN}$(date)${RESET}"

# 14. Last Reboot
section "14. Last Reboot"
echo -e "  ${WHITE}$(who -b | awk '{print $3, $4}')${RESET}"

# 15. Network Connections
section "15. Active Network Connections"
conn=$(netstat -tuln | grep ESTABLISHED | wc -l)
echo -e "  ${WHITE}${conn}${RESET} established connection(s)"

echo ""
echo -e "${DIM}────────────────────────────────────────${RESET}"
echo ""
