# Linux User Onboarding and Offboarding Automation

## Overview
A lab project on Ubuntu 22.04 (LabEx). Bash scripts create user accounts from a CSV file, limit department folders by group, and back up and disable departing users.

## Files
- `onboard.sh`: creates groups, folders and users, and forces a password change at first login
- `offboard.sh`: backs up the home folder, locks and expires the account, and removes extra groups
- `users.csv`: sample users and departments

## How to run
```bash
chmod +x onboard.sh offboard.sh
sudo ./onboard.sh users.csv
sudo ./offboard.sh carol
```

## Results

### Users and groups
![Users and groups](linux%20screenshots/01-users.png)

### Department folder permissions
![Folder permissions](linux%20screenshots/02-folders.png)

### Access test
Alice (IT) can create a file in the IT folder. Bob (HR) is denied.

![Access test](linux%20screenshots/03-access-test.png)

### Offboarding
![Offboarding](linux%20screenshots/04-offboard.png)

### Verification
The account is locked and expired, and the home folder backup exists.

![Verification](linux%20screenshots/05-verify.png)

## What I practiced
Bash scripting, user and group management, Linux permissions (setgid), account lockout and backups.
