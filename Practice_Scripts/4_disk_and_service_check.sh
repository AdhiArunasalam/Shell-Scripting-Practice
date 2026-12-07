#!/bin/bash


#Checks root filesystem usage against a percentage threshold (default: 80)
#and reports whether a given systemd service is active.
#Usage: ./4_disk_and_service_check.sh [service_name] [max_disk_percent]


SERVICE_NAME="${1:-sshd}"
MAX_DISK="${2:-80}"

if ! [[ "$MAX_DISK" =~ ^[0-9]+$ ]]; then
    echo "Error: disk threshold must be a whole number." >&2
    exit 1
fi

DISK_USED="$(df -P / | awk 'NR==2 {gsub(/%/, "", $5); print $5}')"

echo "Root (/) disk usage: ${DISK_USED}% (threshold: ${MAX_DISK}%)"
if [ "$DISK_USED" -ge "$MAX_DISK" ]; then
    echo "Warning: Root disk usage has reached or exceeded ${MAX_DISK}%."
else
    echo "OK: Root disk usage is within limits."
fi

if systemctl is-active --quiet "$SERVICE_NAME"; then
    echo "Service '$SERVICE_NAME': active"
else
    echo "Service '$SERVICE_NAME': inactive or not found"
fi
