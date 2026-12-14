#!/bin/bash
# Wazuh active-response script: scans the file that triggered a FIM
# alert with YARA, and hands off to quarantine.sh on a match.
#
# Wazuh passes alert JSON on stdin; we extract the changed file's path.
# Install at /var/ossec/active-response/bin/yara-scan.sh (mode 750, root).

YARA_BIN="/usr/local/bin/yr"
LOG_FILE="/var/ossec/logs/active-responses.log"
YARA_RULES_DIR="/opt/yara-rules"
QUARANTINE_SCRIPT="/var/ossec/active-response/bin/quarantine.sh"

read -r INPUT_JSON

# Extract the full path of the file that changed (field name depends on
# your Wazuh version's FIM alert schema — adjust jq filter if needed).
FILE_PATH=$(echo "$INPUT_JSON" | jq -r '.parameters.alert.syscheck.path // .parameters.alert.data.path // empty')

if [ -z "$FILE_PATH" ] || [ ! -f "$FILE_PATH" ]; then
    echo "$(date) yara-scan.sh: no valid file path extracted, skipping" >> "$LOG_FILE"
    exit 0
fi

echo "$(date) yara-scan.sh: scanning $FILE_PATH" >> "$LOG_FILE"

MATCH=$("$YARA_BIN" scan "$YARA_RULES_DIR" "$FILE_PATH" 2>>"$LOG_FILE")

if [ -n "$MATCH" ]; then
    echo "$(date) yara-scan.sh: MATCH on $FILE_PATH -> $MATCH" >> "$LOG_FILE"
    "$QUARANTINE_SCRIPT" "$FILE_PATH" "$MATCH"
else
    echo "$(date) yara-scan.sh: no match on $FILE_PATH" >> "$LOG_FILE"
fi

exit 0
