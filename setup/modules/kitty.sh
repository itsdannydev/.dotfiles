[[ -z "$DOTFILES_DIR" ]] && {
    echo "Run via install.sh"
    exit 1
}

install_link \
    "kitty" \
    "$DOTFILES_DIR/config/kitty" \
    "$CONFIG_DIR/kitty"
