# Scripts

### Date: 2026-12-28
I've been learning bash scripting and to practice this new skill I made this simple script that checks whether root SSH login access is permitted or not. Disabling root SSH login stops attackers from directly attacking the one account(root) that has full control of my system and whose username is basically universal.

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



