#!/bin/bash

#Harding Audit

echo "=== Hardening Audit: $(hostname) ==="

root_login=$(sudo sshd -T 2>/dev/null | awk '/^permitrootlogin/ {print $2}')

if [ "$root_login" = "no" ]; then
        echo "[PASS] Root SSH login is disabled"

elif [ -z "$root_login" ]; then
        echo "[SKIP] couldn't read SSH settings"

else
        echo "[FAIL] Root login is: $root_login"
fi
