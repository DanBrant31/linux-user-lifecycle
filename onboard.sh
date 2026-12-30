#!/bin/bash
# Usage: sudo ./onboard.sh users.csv
while IFS=, read -r user dept; do
  groupadd -f "$dept"
  mkdir -p "/srv/company/$dept"
  chgrp "$dept" "/srv/company/$dept"
  chmod 2770 "/srv/company/$dept"

  if id "$user" &>/dev/null; then
    echo "$user exists, skipping"
    continue
  fi

  useradd -m -s /bin/bash -G "$dept" "$user"
  pass=$(openssl rand -base64 12)
  echo "$user:$pass" | chpasswd
  chage -d 0 "$user"   # force password change at first login
  echo "Created $user in $dept. Temp password: $pass"
done < "$1"
