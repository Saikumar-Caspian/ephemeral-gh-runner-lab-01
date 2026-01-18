#!/bin/bash
exec > /dev/console 2>&1

echo "===== STARTUP SCRIPT BEGIN ====="
date
echo "Hostname: $(hostname)"

LOG_FILE="/var/log/startup-log.txt"
echo "Writing log file..."
uptime >> "$LOG_FILE"

echo "Checking gsutil..."
which gsutil || echo "gsutil NOT FOUND"

echo "Waiting for metadata server..."
until curl -sf -H "Metadata-Flavor: Google" \
  http://metadata.google.internal/computeMetadata/v1/instance/service-accounts/default/token
do
  echo "Metadata not ready, sleeping..."
  sleep 2
done

echo "Attempting upload..."
gsutil cp "$LOG_FILE" "gs://${BUCKET_NAME}/vm-logs/$(hostname)-startup.log"
echo "Upload command finished"

echo "===== STARTUP SCRIPT END ====="
