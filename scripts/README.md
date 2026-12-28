# Scripts

Practice scripts, written while learning. Each script should have a
comment header explaining what it does and why I wrote it.

Example header:

```bash
#!/usr/bin/env bash
# Name: check_failed_logins.sh
# Purpose: Parses auth.log for failed SSH login attempts and counts by IP
# Date: 2026-07-05
# Notes: Written while practicing basic log analysis / brute-force detection
```


I've been learning bash scripting and to practice my skills I made this simple script that checks whether Root SSH login access is permitted or not. Disabling root SSH login stops attackers from directly attacking the one account(root) that has full control of my system and whose username is basically universal

```bash
#!/bin/bash

#SSH Permissions check

echo "=== SSH Audit: $(hostname) ==="

root_login=$(sudo sshd -T 2>/dev/null | awk '/^permitrootlogin/ {print $2}')

if [ "$root_login" = "no" ]; then
        echo "[PASS] Root SSH login is disabled"

elif [ -z "$root_login" ]; then
        echo "[SKIP] couldn't read SSH settings"

else
        echo "[FAIL] Root login is: $root_login"
fi
```



