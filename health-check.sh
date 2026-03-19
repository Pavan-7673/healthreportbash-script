#!/bin/bash
disk=$(df / | tail -1 | awk '{print $5}' | tr -d '%')
if [ $disk -ge 80 ]; then
	echo "disk is critical"
elif [ $disk -ge 60 ]; then
	echo "Warning"
else
	echo "Normal"
fi

