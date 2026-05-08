#!/usr/bin/env bash

ALL_WORKSPACES=$(aerospace list-workspaces --all)
FOCUSED_WORKSPACE=$(aerospace list-workspaces --focused)

update_workspace_icon() {
    local workspace_id=$1
    local item_name="space.$workspace_id"

    local APP_ICONS=""
    while read -r app_name; do
        APP_ICONS+="$($CONFIG_DIR/plugins/icon_map_fn.sh "$app_name") "
    done < <(aerospace list-windows --workspace "$workspace_id" | awk -F '|' '{print $2}')

    APP_ICONS="${APP_ICONS%" "}"

    if [ -z "$APP_ICONS" ]; then
        local DISPLAY="$workspace_id"
        local FONT="JetBrainsMono Nerd Font:Bold:13.0"
    else
        local DISPLAY="$APP_ICONS"
        local FONT="sketchybar-app-font:Regular:13.0"
    fi

    if [ "$workspace_id" == "$FOCUSED_WORKSPACE" ]; then
        sketchybar --set "$item_name" \
            label="$DISPLAY" \
            label.font="$FONT" \
            label.color=0xddffffff \
            background.color=0x58000000 \
            background.drawing=on
    else
        sketchybar --set "$item_name" \
            label="$DISPLAY" \
            label.font="$FONT" \
            label.color=0xddffffff \
            background.drawing=off
    fi
}

for workspace_id in $ALL_WORKSPACES; do
    update_workspace_icon $workspace_id
done