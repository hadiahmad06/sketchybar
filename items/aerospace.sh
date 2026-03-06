#!/bin/bash

INDEX=0
ALL_WORKSPACES=$(aerospace list-workspaces --all)

for sid in $ALL_WORKSPACES; do
  sketchybar --add item space.$sid left \
    --subscribe space.$sid aerospace_workspace_change front_app_switched \
    --set space.$sid \
    background.color=0x58000000 \
    background.corner_radius=6 \
    background.height=24 \
    background.drawing=off \
    icon.drawing=off \
    label.padding_left=6 \
    label.padding_right=6 \
    label.font="JetBrainsMono Nerd Font:Bold:13.0" \
    label.color=0xffffffff \
    click_script="aerospace workspace $sid" \
    script="$CONFIG_DIR/plugins/aerospace.sh $sid"

  if [[ $sid != $(echo "$ALL_WORKSPACES" | tail -n1) ]]; then
    sketchybar --add item space_separator.$sid left \
      --set space_separator.$sid \
      label.drawing=off \
      icon="·" \
      icon.color=0xddffffff \
      icon.padding_left=2 \
      icon.padding_right=2 \
      icon.font="JetBrainsMono Nerd Font Mono:Regular:10.0"
  fi

  INDEX=$((INDEX + 1))
done

# Populate all workspaces on startup
for sid in $ALL_WORKSPACES; do
  "$CONFIG_DIR/plugins/aerospace.sh" "$sid"
done