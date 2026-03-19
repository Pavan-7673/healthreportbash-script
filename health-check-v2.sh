#!/bin/bash
disk=$(df -h / | tail -1 | awk '{print $5}' | tr -d '%')
if [ $disk -ge 80 ]; then
	echo "disk is critical"
elif [ $disk -ge 60 ]; then
	echo "disk is in warning"
else
	echo "disk is normal"
fi
