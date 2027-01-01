#!/bin/bash
#!/usr/bin/env bash
set -e

LOG_DIR="${1:-/var/log/app}"
LOG_GROUP="${2:-www-data}"

mkdir -p "$LOG_DIR"
chown root:"$LOG_GROUP" "$LOG_DIR"
chmod 2750 "$LOG_DIR"

cat <<EOF > /etc/logrotate.d/app
$LOG_DIR/*.log {
    daily
    rotate 7
    missingok
    notifempty
    compress
    create 0640 root $LOG_GROUP
}
EOF

