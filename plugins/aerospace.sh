#!/usr/bin/env bash

# Ensure it's executable:
# chmod +x ~/.config/sketchybar/plugins/aerospace.sh

# DEFAULT_ICONS=(":code:" ":discord:" ":spotify:" ":arc:")
ALL_WORKSPACES=$(aerospace list-workspaces --all)
FOCUSED_WORKSPACE=$(aerospace list-workspaces --focused)

update_workspace_icon() {
    local workspace_id=$1
    local item_name="space.$workspace_id"

    local APP_ICONS=""
    while read -r app_name; do
        APP_ICONS+="$($CONFIG_DIR/plugins/icon_map_fn.sh "$app_name") "
    done < <(aerospace list-windows --workspace "$workspace_id" | awk -F '|' '{print $2}')

    # Trim trailing space
    APP_ICONS="${APP_ICONS%" "}"

    if [ -z "$APP_ICONS" ]; then
        APP_ICONS="$workspace_id"
    fi

    if [ "$workspace_id" == "$FOCUSED_WORKSPACE" ]; then
        sketchybar --set "$item_name" label="$APP_ICONS" background.drawing=on
    else
        sketchybar --set "$item_name" label="$APP_ICONS" background.drawing=off
    fi
}

update_workspace_icon $1

# for workspace_id in $ALL_WORKSPACES;