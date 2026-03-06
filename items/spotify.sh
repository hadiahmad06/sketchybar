#!/bin/bash

SPOTIFY_EVENT="com.spotify.client.PlaybackStateChanged"

sketchybar --add event spotify_change $SPOTIFY_EVENT \
  --add item spotify e \
  --set spotify \
  icon.padding_left=7 \
  icon= \
  script="$PLUGIN_DIR/spotify.sh" \
  --subscribe spotify spotify_change
