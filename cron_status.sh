#!/bin/bash

slack_webhook="https://hooks.slack.com/services/xxxxxxxx/xxxxxxxxx/xxxxxxxxxxxxxxx"

send_slack_alert() {
	local message="$1"

curl -X POST \
-H "Content-type: application/json" \
--data "{\"text\":\"$message\"}" \
"$slack_webhook"
}

service_status_file="/home/niteen/projects/linux-monitor-project/cron_file.txt"

service_status=$(systemctl is-active cron)
current_service_status=$(cat "$service_status_file" 2>/dev/null)

if [[ "$service_status" == "inactive" ]]; then

    if [[ "$current_service_status" == "UP" ]]; then
	    message="ALERT : cron service is DOWN $(hostname)"
	    echo "$message"
	    send_slack_alert "$message"
	    echo "DOWN" > "$service_status_file"
    fi

else

    if [[ "$service_status" == "active" ]]; then

        if [[ "$current_service_status" == "DOWN" ]]; then
		message="RECOVERED : cron service is UP $(hostname)"
		echo "$message"
		send_slack_alert "$message"
		echo "UP" > "$service_status_file"
        fi

    fi

fi
