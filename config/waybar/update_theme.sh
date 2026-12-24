DOTFILES_ROOT="$1"
ACCENT="$(< "$DOTFILES_ROOT/themes/accent.color")"
WAYBAR_DIR="$DOTFILES_ROOT/config/waybar"

# Pick black or white text for on top of the accent, based on how bright the accent is
r=$(( 16#${ACCENT:1:2} )) g=$(( 16#${ACCENT:3:2} )) b=$(( 16#${ACCENT:5:2} ))
if (( (299*r + 587*g + 114*b) / 1000 > 128 )); then
    ON_ACCENT="#101014"
else
    ON_ACCENT="#ffffff"
fi

# style.css = the two accent colors + base.css
{
    echo "@define-color accent $ACCENT;"
    echo "@define-color on_accent $ON_ACCENT;"
    cat "$WAYBAR_DIR/base.css"
} > "$WAYBAR_DIR/style.css"

# Reload waybar (SIGUSR2 reloads both config and css), no need to restart
pkill -SIGUSR2 waybar 2>/dev/null || true
