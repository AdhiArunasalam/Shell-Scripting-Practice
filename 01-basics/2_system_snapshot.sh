#!/usr/bin/env bash


HOST="$(hostname)"
KERNEL="$(uname -r)"
UPTIME_INFO="$(uptime -p)"
ROOT_DISK="$(df -h / | awk 'NR==2 {print $5 " used (" $3 "/" $2 ")"}')"

echo "Host:   $HOST"
echo "Kernel: $KERNEL"
echo "Uptime: $UPTIME_INFO"
echo "Root /: $ROOT_DISK"
