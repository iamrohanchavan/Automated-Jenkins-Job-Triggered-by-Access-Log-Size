#!/bin/bash

LOG_FILE="/var/log/httpd/access_log"
MAX_SIZE=$((1024*1024*1024))

JENKINS_URL="http://localhost:8080/job/log-upload-to-s3/build"
USER="admin"
API_TOKEN="11e6ecc5e3be08062cd76eef868cbd62e2"

FILE_SIZE=$(sudo stat -c%s "$LOG_FILE")

echo "Current log size: $FILE_SIZE"

if [ "$FILE_SIZE" -gt "$MAX_SIZE" ]; then
    echo "Log file exceeded 1GB. Triggering Jenkins job..."

    curl -X POST "$JENKINS_URL" \
    --user $USER:$API_TOKEN

else
    echo "Log size is under limit."
fi
