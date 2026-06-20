#!/bin/bash

threshold=80
state_file="/home/niteen/projects/linux-monitor-project/cpu_state.txt"
current_idle=$(top -bn1 | grep "Cpu(s)" | awk -F',' '{print $4}' | awk '{print $1}')

current_usage=$(printf "%.0f" "$(echo "100 - $current_idle" | bc)")
current_state=$(cat $state_file)
#echo $current_usage

if [[ $current_usage -gt $threshold ]]; then
	if [[ "$current_state" != "ALERT" ]]; then
		echo "ALERT : CPU utilization exceeded 80%"
		echo "ALERT" > $state_file
	fi

else
	if [[ "$current_state" != "OK" ]]; then
		echo "cpu under control"
		echo "OK" > $state_file
	fi

fi
# Version 2
