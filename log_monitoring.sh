#!/bin/bash

logfile="/home/niteen/projects/linux-monitor-project/logs/application.log"
state_file="/home/niteen/projects/linux-monitor-project/last_line.txt"
last_processed=$(cat $state_file)

current_line=$(wc -l < "$logfile")
#echo "$current_line" > "$state_file"

echo "last processed line  number is $last_processed"
echo "Current line number is $current_line"
