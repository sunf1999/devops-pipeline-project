#!/bin/bash
DATE=$(date '+%Y-%m-%d %H:%M:%S')
LOGFILE=/home/vagrant/gitrepos/devops-pipeline-project/logs/health-report.log

> $LOGFILE

echo "==== System Health Check: $DATE ====" | tee -a "$LOGFILE" 
echo "" | tee -a "$LOGFILE"

echo "---- Data Usage ----" | tee -a "$LOGFILE"
df -h | tee -a "$LOGFILE"
echo "" | tee -a "$LOGFILE"

echo "---- Memory Usage ----" | tee -a "$LOGFILE"
free -h | tee -a "$LOGFILE"
echo "" | tee -a "$LOGFILE"

echo "---- Top 5 Proccess ----" | tee -a "$LOGFILE"
ps aux --sort=-cpu | head -6 | tee -a "$LOGFILE"
echo"" | tee -a "$LOGFILE"

echo "-- SSH Running --" | tee -a "$LOGFILE"
if pgrep -x "sshd"; then
	echo "SSH is Running" | tee -a "$LOGFILE"
	else 
	echo "SSH is Stopped" | tee -a "$LOGFILE"
fi
echo "" | tee -a "$LOGFILE"

echo  "---- Network Connectivity ----" | tee -a "$LOGFILE"
if ping -c 1 google.com &>/dev/null;
	then echo "Internet OK" | tee -a "$LOGFILE"
	else echo "Internet Failed" | tee -a "$LOGFILE"
fi
echo "" | tee -a "$LOGFILE"

echo "---- Opening Listening Ports ----" | tee -a "$LOGFILE"
sudo ss -tulnp | tee -a "$LOGFILE"
echo "" | tee -a "$LOGFILE"

echo "Report Saved to: $LOGFILE"
echo "" | tee -a "$LOGFILE"

