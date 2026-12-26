#!/usr/bin/env bash
# Deprecated: DMS now manages idle, lock, sleep, and screen power.
# Configure them in DMS Settings → Power & Battery and Settings → Lock Screen.
# Use `dms ipc call inhibit toggle` for a caffeine/idle-inhibit toggle.
echo "idle-handler.sh is obsolete: idle/lock/power are managed by DMS." >&2
exit 0
