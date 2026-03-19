#!/bin/bash
print_header(){
	echo "server health check report"
	echo "Date: $(date)"
	echo "Server: $(hostname)"
}
check_disk(){
	disk=$(df -h / | tail -1 | awk '{print $5}' | tr -d '%')
	if [ $disk -ge 80 ]; then
		echo "Disk: Critical ($disk%)"
	elif [ $disk -ge 60 ]; then
		echo "Disk: warning ($disk%)"
	else
		echo "Disk: Normal"
	fi
}
check_memory(){
	memory=$(free | grep Mem | awk '{print int($3/$2 * 100)}')
	if [ $memory -ge 80 ]; then
		echo "Memory: Critical ($memory%)"
	elif [ $memory -ge 60 ]; then
		echo "Memory: Warning ($memory%)"
	else
		echo "Memory: Normal"
	fi
}
check_service(){
	service=$1
	if systemctl is-active $service > /dev/null 2>&1; then
		echo "$service: Running"
	else
		echo "$service: Down"
	fi
}
print_header
check_disk
check_memory
check_service ssh
check_service nginx
check_service cron
echo "Health check completed"
