[[ -z "$DOTFILES_DIR" ]] && {
    echo "Run via install.sh"
    exit 1
}

install_link \
    "mako" \
    "$DOTFILES_DIR/config/mako" \
    "$CONFIG_DIR/mako"
