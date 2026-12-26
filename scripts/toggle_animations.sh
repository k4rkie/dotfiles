#!/usr/bin/env bash
# Toggle MangoWM animations in the DMS-managed animations fragment.
path_to_animations="$HOME/dotfiles/mango/dms/animations.conf"
is_animations_on="$(grep -m 1 '^animations=' "$path_to_animations" | cut -d = -f 2)"

if [ "$is_animations_on" = "0" ]; then
  sed -i "s/^animations=0/animations=1/" "$path_to_animations"
else
  sed -i "s/^animations=1/animations=0/" "$path_to_animations"
fi

mmsg dispatch reload_config
