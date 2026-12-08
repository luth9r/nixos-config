#!/usr/bin/env bash
# Clean Wayland Screenshot Utility using hyprshot & satty

SAVE_DIR="$HOME/Pictures/Screenshots"
mkdir -p "$SAVE_DIR"
FILENAME="screenshot_$(date +"%Y-%m-%d_%H-%M-%S").png"

case "$1" in
    edit)
        hyprshot -m region --freeze --raw | satty --filename - --output-filename "$SAVE_DIR/$FILENAME"
        ;;
    full)
        hyprshot -m output -o "$SAVE_DIR" -f "$FILENAME" --silent
        ;;
    area|quick|*)
        hyprshot -m region --freeze -o "$SAVE_DIR" -f "$FILENAME" --silent
        ;;
esac
