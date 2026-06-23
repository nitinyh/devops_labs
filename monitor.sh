echo "==============================="
echo "  Linux System Health Monitor  "
echo "==============================="

echo ""
echo "hostname : " 
hostname

echo ""
echo "Current data and time "
date

echo " "
echo "system uptime"
uptime

echo ""
echo "memory usage "
free -h

echo ""
echo "Disk usage "
df -h

echo ""
echo "CPU information "
lscpu | head

echo ""
echo "Top 5 running processes "
ps aux --sort=-%mem | head -n 6
