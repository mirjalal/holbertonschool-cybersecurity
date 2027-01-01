#!/bin/bash
mkdir -p "$1"
chown s+ root:"$2"
chmod 2750 "$1"

cat <<EOF > /etc/logrotate.d/app
$LOG_DIR/*.log {
    daily
    rotate 7
    missingok
    notifempty
    compress
    create 0640 root $2
}
EOF

