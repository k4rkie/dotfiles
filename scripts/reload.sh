#!/usr/bin/env bash
# Reload MangoWM config and show a DMS toast.
mmsg dispatch reload_config
if ! dms ipc call toast info "Config reloaded" >/dev/null 2>&1; then
  notify-send "Config" "Config reloaded"
fi
