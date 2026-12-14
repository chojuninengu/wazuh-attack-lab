#!/bin/bash
# Moves a file flagged by YARA into quarantine and logs a high-severity
# marker that a custom Wazuh rule can match on.
#
# Usage: quarantine.sh <file_path> <yara_match_description>
# Install at /var/ossec/active-response/bin/quarantine.sh (mode 750, root).

QUARANTINE_DIR="/var/ossec/quarantine"
LOG_FILE="/var/ossec/logs/active-responses.log"

FILE_PATH="$1"
MATCH_INFO="$2"

mkdir -p "$QUARANTINE_DIR"

if [ -f "$FILE_PATH" ]; then
    TIMESTAMP=$(date +%s)
    BASENAME=$(basename "$FILE_PATH")
    DEST="${QUARANTINE_DIR}/${TIMESTAMP}_${BASENAME}"

    mv "$FILE_PATH" "$DEST"
    chmod 000 "$DEST"

    # This line format is what wazuh-rules/yara-quarantine.xml matches on.
    echo "$(date) QUARANTINE_ACTION file=$FILE_PATH moved_to=$DEST match=\"$MATCH_INFO\"" >> "$LOG_FILE"
else
    echo "$(date) quarantine.sh: file $FILE_PATH no longer exists, skipping" >> "$LOG_FILE"
fi
