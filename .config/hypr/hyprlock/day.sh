#!/usr/bin/env bash
# Next prayer and bro's next alarm for hyprlock. The bar saves bro's answer in memory

prayer=$(flock "$XDG_RUNTIME_DIR/prayer.lock" bun ~/.config/waybar/prayer/prayer.cjs | jq -r '.text // empty')
alarm=$(jq -r '.text // empty' "$XDG_RUNTIME_DIR/bro-bar.json" 2>/dev/null | grep -oP '⏰ *\K.*')
[ ${#alarm} -gt 45 ] && alarm="${alarm:0:44}…"

out="$prayer${prayer:+${alarm:+  ·  }}$alarm"
out=${out//&/\&amp;}
echo "${out//</\&lt;}"
