#!/bin/bash

# Define the log file to monitor
LOG="/var/log/auth.log"

# Extract the IP address of the attacker based on failed login attempts
ATTACKER=$(grep "Failed password" $LOG | awk '{print $(NF-3)}' | sort | uniq -c | sort -nr | awk '$1 > 5 {print $2}')

# Check if any attacker IPs were identified
if [ -n "$ATTACKER" ]; then
    for IP in $ATTACKER; do
        # Log the incident with a timestamp
        echo "$(date) Brute force detected from $IP" >> logs/incidents.log

        # Block the attacker using UFW
        ufw deny from $IP
    done
fi

# Optional: Notify the SOC team (example placeholder for email notification)
# echo "Brute force attack detected from $ATTACKER" | mail -s "Brute Force Alert" soc-team@example.com
