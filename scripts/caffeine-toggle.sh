#!/usr/bin/env bash
# Toggle idle inhibition using DMS's built-in inhibit (replaces swayidle hack).
exec dms ipc call inhibit toggle
