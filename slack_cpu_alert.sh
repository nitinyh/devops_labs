#!/bin/bash

state_file="/home/niteen/projects/linux-monitor-project/disk_state.txt"

WEBHOOK_URL="https://hooks.slack.com/services/xxxxxxxxxxxxxxx/xxxxxxxxxxxxx/xxxxxxxxxx"

threshold=85

usage=$(df -h / | awk 'NR==2 {print $5}'| cut -d "%" -f1)

send_slack_alert() {
    local message="$1"

    curl -s -X POST \
    -H "Content-type: application/json" \
    --data "{\"text\":\"$message\"}" \
    "$WEBHOOK_URL" > /dev/null
}

if [[ $usage -gt $threshold ]]; then
    if [[ $current_state != "ALERT" ]]; then

        message="🚨 ALERT
Server: $(hostname)
Disk Usage: $usage%
Time: $(date)"

        echo "$message"
        send_slack_alert "$message"

        echo ALERT > "$state_file"
    fi

else
    if [[ $current_state != "OK" ]]; then

        message="✅ RECOVERED
Server: $(hostname)
Disk Usage: $usage%
Time: $(date)"

        echo "$message"
        send_slack_alert "$message"

        echo OK > "$state_file"
    fi
fi
