#!/bin/sh
# Switch niri keyboard layouts.
#
# Layouts come from the xkb section in ~/.config/niri/config.kdl: "us,ru,ua"
#   0 = English (US), 1 = Russian, 2 = Ukrainian
#
# Usage:
#   keyboard-layout.sh toggle   # English (US) <-> Russian        (main hotkey, Mod+Space)
#   keyboard-layout.sh cycle    # English -> Russian -> Ukrainian (Mod+Shift+Space)
#   keyboard-layout.sh <index>  # switch to an exact layout index
set -eu

info=$(niri msg -j keyboard-layouts)
idx=$(printf '%s\n' "$info" | jq -r '.current_idx')
count=$(printf '%s\n' "$info" | jq -r '.names | length')

[ "$count" -ge 2 ] || exit 0

case "${1:-toggle}" in
    toggle)
        if [ "$idx" -eq 0 ]; then target=1; else target=0; fi
        ;;
    cycle)
        target=$(( (idx + 1) % count ))
        ;;
    *)
        target=$(( $1 ))
        ;;
esac

# Keep the target inside the configured range (in case the layout list changes).
target=$(( target % count ))

niri msg action switch-layout "$target" >/dev/null
