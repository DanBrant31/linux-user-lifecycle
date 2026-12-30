#!/bin/bash
# Usage: sudo ./offboard.sh username
user=$1
id "$user" &>/dev/null || { echo "No such user"; exit 1; }
mkdir -p /var/backups/offboarded
chmod 700 /var/backups/offboarded
tar -czf "/var/backups/offboarded/$user-$(date +%F).tar.gz" -C /home "$user" || exit 1
usermod -L -G "" "$user"   # lock password, remove extra groups
chage -E 0 "$user"         # expire the account
echo "$user disabled and home folder backed up"
