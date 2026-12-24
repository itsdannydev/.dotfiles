#!/usr/bin/env bash
# Rofi mode with one invisible row, listed before the apps. It is only selected while the
# search bar is empty, so pressing Enter then picks this and closes rofi instead of opening an app.

# rofi calls this again when the row is picked: print nothing => rofi closes
[[ "${ROFI_RETV:-0}" != 0 ]] && exit 0

printf '\u200b\n'   # zero-width space: never matches anything you type
