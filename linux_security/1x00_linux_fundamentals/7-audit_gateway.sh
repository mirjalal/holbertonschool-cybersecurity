#!/bin/bash
USER_NAME="${1:-auditor}"
WRAPPER="/usr/local/bin/audit-read-secret"
printf '#!/usr/bin/env bash\ncat /var/www/html/secret_config.php\n' > "$WRAPPER"
chown root:root "$WRAPPER" && chmod 755 "$WRAPPER"
echo "$USER_NAME ALL=(root) NOPASSWD: $WRAPPER" > /etc/sudoers.d/audit-read-secret
chmod 440 /etc/sudoers.d/audit-read-secret
