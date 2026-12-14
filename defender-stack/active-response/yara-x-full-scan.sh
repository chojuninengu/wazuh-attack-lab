#!/bin/bash
# Full-machine YARA-X scan script that reports matches to Wazuh via
# /var/log/yara-x-scan.log (matched by wazuh-rules/yara-quarantine.xml rule 100201).

YARA_BIN="/usr/local/bin/yr"
YARA_RULES_DIR="/opt/yara-rules"
LOG_FILE="/var/log/yara-x-scan.log"
SCAN_PATHS=(/home /tmp /var/www /etc /opt /usr/local /root)

touch "$LOG_FILE"
chmod 644 "$LOG_FILE"

echo "$(date) yara-x-full-scan: starting scan" >> "$LOG_FILE"

for target in "${SCAN_PATHS[@]}"; do
    [ -e "$target" ] || continue
    while IFS= read -r line; do
        [ -z "$line" ] && continue
        echo "$(date) YARA_FULL_SCAN_MATCH $line" >> "$LOG_FILE"
    done < <("$YARA_BIN" scan --recursive "$YARA_RULES_DIR" "$target" 2>>"$LOG_FILE")
done

echo "$(date) yara-x-full-scan: completed scan" >> "$LOG_FILE"
