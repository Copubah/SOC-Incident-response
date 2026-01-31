# Incident Response Project

## Overview
This project is designed to detect and respond to brute force SSH attacks on a Linux-based server. It includes a detection script that monitors authentication logs, identifies malicious IPs, and blocks them using UFW firewall rules.

## Repository Structure
- scripts/: Contains the detection script `detect_bruteforce.sh`.
- logs/: Stores log files, including `incidents.log` for recording detected attacks.
- docs/: Contains additional documentation related to the project.
- screenshots/: Placeholder for visual evidence or screenshots.

## Detection Script: `detect_bruteforce.sh`
The script monitors `/var/log/auth.log` for repeated failed SSH login attempts and blocks the attacker's IP using UFW.

### How It Works
1. Reads `/var/log/auth.log` to identify failed login attempts.
2. Extracts the IP addresses of attackers with more than 5 failed attempts.
3. Logs the incident in `logs/incidents.log`.
4. Blocks the attacker's IP using UFW.
5. (Optional) Sends an alert to the SOC team.

### Usage
1. Ensure the script is executable:
   ```bash
   chmod +x scripts/detect_bruteforce.sh
   ```
2. Run the script:
   ```bash
   ./scripts/detect_bruteforce.sh
   ```
3. Check the `logs/incidents.log` file for details of blocked IPs.

### Example Log Entry
```
Jan 31 12:00:00 Brute force detected from 192.168.1.100
```

## Recommendations
- Schedule the script to run periodically using `cron`:
  ```bash
  crontab -e
  ```
  Add the following line to run the script every 5 minutes:
  ```
  */5 * * * * /path/to/scripts/detect_bruteforce.sh
  ```
- Regularly review `logs/incidents.log` for patterns and anomalies.
- Update the script to integrate with SIEM tools for centralized monitoring.

## Notes
- Keep the repository structure clean and organized.
- Update this file whenever new conventions or workflows are introduced.