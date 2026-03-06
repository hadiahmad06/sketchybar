#!/bin/bash

sketchybar --add item chevron left \
  --set chevron \
  icon='' \
  label.drawing=off \
  background.drawing=off

sketchybar --add item front_app q \
  --set front_app \
  icon.font="sketchybar-app-font:Regular:14.0" \
  script="$PLUGIN_DIR/front_app.sh" \
  --subscribe front_app front_app_switched
