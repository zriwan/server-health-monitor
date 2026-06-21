#!/bin/bash

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

CPU_STATUS="HEALTHY"
MEM_STATUS="HEALTHY"
DISK_STATUS="HEALTHY"
NET_STATUS="HEALTHY"
SERVICE_STATUS="HEALTHY"

check_cpu() {
    echo ""
    echo "===== CPU HEALTH ====="

    cpu_idle=$(top -bn1 | grep "Cpu(s)" | awk '{print $8}' | cut -d. -f1)
    cpu_usage=$((100 - cpu_idle))

    echo "CPU Usage: ${cpu_usage}%"

    if [ "$cpu_usage" -gt 80 ]; then
        CPU_STATUS="WARNING"
        echo -e "${RED}STATUS: WARNING${NC}"
        echo -e "${YELLOW}Suggestion: Investigate high CPU consuming processes${NC}"
        echo ""
        echo "Top CPU Processes:"
        ps aux --sort=-%cpu | head -5
    else
        echo -e "${GREEN}STATUS: HEALTHY${NC}"
    fi
}

check_memory() {
    echo ""
    echo "===== MEMORY HEALTH ====="

    mem_usage=$(free | awk '/Mem:/ {printf("%.0f"), $3/$2*100}')
    echo "Memory Usage: ${mem_usage}%"

    if [ "$mem_usage" -gt 80 ]; then
        MEM_STATUS="WARNING"
        echo -e "${RED}STATUS: WARNING${NC}"
        echo -e "${YELLOW}Suggestion: Investigate memory-heavy applications${NC}"
        echo ""
        echo "Top Memory Processes:"
        ps aux --sort=-%mem | head -5
    else
        echo -e "${GREEN}STATUS: HEALTHY${NC}"
    fi
}

check_disk() {
    echo ""
    echo "===== DISK HEALTH ====="

    disk_usage=$(df / | awk 'NR==2 {gsub("%",""); print $5}')
    echo "Disk Usage: ${disk_usage}%"

    if [ "$disk_usage" -gt 80 ]; then
        DISK_STATUS="WARNING"
        echo -e "${RED}STATUS: WARNING${NC}"
        echo -e "${YELLOW}Suggestion: Clean logs and temporary files${NC}"
        echo ""
        echo "Largest Directories:"
        sudo du -sh /* 2>/dev/null | sort -hr | head -5
    else
        echo -e "${GREEN}STATUS: HEALTHY${NC}"
    fi
}

check_network() {
    echo ""
    echo "===== NETWORK HEALTH ====="

    if ping -c 2 8.8.8.8 > /dev/null 2>&1; then
        echo "Internet Connectivity: OK"
        echo -e "${GREEN}STATUS: HEALTHY${NC}"
    else
        NET_STATUS="WARNING"
        echo "Internet Connectivity: FAILED"
        echo -e "${RED}STATUS: WARNING${NC}"
        echo -e "${YELLOW}Suggestions:${NC}"
        echo "- Check network interface"
        echo "- Verify default gateway"
        echo "- Check DNS configuration"
    fi
}

check_services() {
    echo ""
    echo "===== SERVICE HEALTH ====="

    failed_count=$(systemctl --failed --no-legend | wc -l)

    if [ "$failed_count" -gt 0 ]; then
        SERVICE_STATUS="WARNING"
        echo "Failed Services Found: $failed_count"
        echo -e "${RED}STATUS: WARNING${NC}"
        echo ""
        systemctl --failed --no-pager
        echo ""
        echo -e "${YELLOW}Suggestions:${NC}"
        echo "- Review service logs"
        echo "- Restart failed service"
        echo "- Check dependencies"
    else
        echo "No Failed Services Found"
        echo -e "${GREEN}STATUS: HEALTHY${NC}"
    fi
}

generate_summary() {
    echo ""
    echo "===================================="
    echo "       SERVER HEALTH SUMMARY"
    echo "===================================="

    echo "CPU Status      : $CPU_STATUS"
    echo "Memory Status   : $MEM_STATUS"
    echo "Disk Status     : $DISK_STATUS"
    echo "Network Status  : $NET_STATUS"
    echo "Service Status  : $SERVICE_STATUS"
    echo ""

    if [[ "$CPU_STATUS" == "WARNING" || "$MEM_STATUS" == "WARNING" || "$DISK_STATUS" == "WARNING" || "$NET_STATUS" == "WARNING" || "$SERVICE_STATUS" == "WARNING" ]]; then
        echo -e "${RED}OVERALL STATUS: ATTENTION REQUIRED${NC}"
    else
        echo -e "${GREEN}OVERALL STATUS: HEALTHY${NC}"
    fi
}

generate_recommendations() {
    echo ""
    echo "===== RECOMMENDATIONS ====="

    [ "$CPU_STATUS" = "WARNING" ] && echo "- Review top CPU-consuming processes"
    [ "$MEM_STATUS" = "WARNING" ] && echo "- Investigate memory-heavy applications"
    [ "$DISK_STATUS" = "WARNING" ] && echo "- Clean logs and temporary files"
    [ "$NET_STATUS" = "WARNING" ] && echo "- Verify network and DNS configuration"
    [ "$SERVICE_STATUS" = "WARNING" ] && echo "- Check failed services and logs"

    if [[ "$CPU_STATUS" == "HEALTHY" && "$MEM_STATUS" == "HEALTHY" && "$DISK_STATUS" == "HEALTHY" && "$NET_STATUS" == "HEALTHY" && "$SERVICE_STATUS" == "HEALTHY" ]]; then
        echo -e "${GREEN}No action required.${NC}"
    fi
}

check_uptime() {
    echo ""
    echo "===== UPTIME ====="
    uptime -p
}

check_load() {
    echo ""
    echo "===== LOAD AVERAGE ====="
    uptime | awk -F'load average:' '{print $2}'
}

main() {

 
    check_cpu
    check_memory
    check_disk
    check_network
    check_services
    generate_summary
    generate_recommendations
    check_uptime
    check_load
}

main
