#!/bin/bash
LOG="$HOME/health.log"
ts=$(date '+%F %T')
disk=$(df -h / | awk 'NR==2 {print $5}')
mem=$(free -m | awk '/Mem:/ {printf "%.0f%%", $3/$2*100}')
if systemctl is-active --quiet nginx; then web=up; else web=DOWN; fi
echo "$ts disk=$disk mem=$mem nginx=$web" >> "$LOG"
EOF
