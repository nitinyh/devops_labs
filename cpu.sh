#!/bin/bash

health_check=$(df -h / | awk 'NR==2 {print $5}' | cut -d"%" -f1)

#echo "$health_check"

if [[ $health_check -gt 85 ]]; then
	#echo "disk utilization is more than 85%"
	echo "WARNIING: disk used is at ${health_check}%"
else
	echo "OK : disk utilization is normal at ${health_check}%"
fi
