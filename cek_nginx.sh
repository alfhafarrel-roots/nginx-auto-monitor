#!/bin/bash

SERVICE="nginx"
LOG_FILE="$HOME/nginx_monitor.log"

if pgrep -x "$SERVICE" > /dev/null
then
    echo "$(date): $SERVICE berjalan dengan normal." >> "$LOG_FILE"
else
    echo "$(date): $SERVICE mati! Mencoba menyalakan kembali..." >> "$LOG_FILE"
    sudo systemctl start "$SERVICE" >> "$LOG_FILE" 2>&1
fi
# Script monitoring Nginx otomatis
