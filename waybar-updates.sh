#!/bin/bash

# Check for official repo updates
if command -v checkupdates &>/dev/null; then
    OFFICIAL=$(checkupdates 2>/dev/null | wc -l)
else
    OFFICIAL=0
fi

# Check for AUR updates
if command -v yay &>/dev/null; then
    AUR=$(yay -Qua 2>/dev/null | wc -l)
else
    AUR=0
fi

TOTAL=$((OFFICIAL + AUR))

if [ "$TOTAL" -eq 0 ]; then
    echo " 0 ⬆"
else
    echo " $TOTAL ⬆ ($OFFICIAL+$AUR)"
fi
