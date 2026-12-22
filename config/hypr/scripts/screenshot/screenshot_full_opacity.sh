# Save current opacity values 
# hyprctl getoption returns a json output. jq .float gives us the value of float key in the json
ACTIVE=$(hyprctl getoption decoration:active_opacity -j | jq .float)
INACTIVE=$(hyprctl getoption decoration:inactive_opacity -j | jq .float)

# Set full opacity (hyprctl keyword does not work with the lua config, so use eval)
hyprctl eval "hl.config({ decoration = { active_opacity = 1.0, inactive_opacity = 1.0 } })"

# Small delay so it visually applies
sleep 0.05

# Take screenshot and copy to clipboard with saving.
mkdir -p ~/Pictures/screenshots/ 
grim -g "$(slurp)" ~/Pictures/screenshots/screenshot_$(date +'%Y-%m-%d_%H-%M-%S').png

# Restore previous opacity
hyprctl eval "hl.config({ decoration = { active_opacity = $ACTIVE, inactive_opacity = $INACTIVE } })"
