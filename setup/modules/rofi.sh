[[ -z "$DOTFILES_DIR" ]] && {
    echo "Run via install.sh"
    exit 1
}

install_link \
    "rofi" \
    "$DOTFILES_DIR/config/rofi" \
    "$CONFIG_DIR/rofi"
