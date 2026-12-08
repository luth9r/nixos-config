#!/usr/bin/env bash
# Fast Wallpaper Switcher with Visual Rofi Thumbnail Previews & Dynamic Matugen Theming

CURRENT_WALL_LINK="$HOME/.cache/current_wallpaper"
mkdir -p "$HOME/.cache"

# Locate primary wallpapers directory in monorepo
if [ -d "$HOME/Projects/nixos-config/wallpapers" ]; then
    WALLPAPER_DIR="$HOME/Projects/nixos-config/wallpapers"
elif [ -d "$HOME/nixos-config/wallpapers" ]; then
    WALLPAPER_DIR="$HOME/nixos-config/wallpapers"
elif [ -d "$HOME/dotfiles/wallpapers" ]; then
    WALLPAPER_DIR="$HOME/dotfiles/wallpapers"
else
    WALLPAPER_DIR="$HOME/Projects/nixos-config/wallpapers"
    mkdir -p "$WALLPAPER_DIR"
fi

find_default_wall() {
    for candidate in \
        "$WALLPAPER_DIR/default.jpg" \
        "$WALLPAPER_DIR/default.png" \
        "$WALLPAPER_DIR/default.webp"; do
        if [ -f "$candidate" ]; then
            echo "$candidate"
            return 0
        fi
    done
    find "$WALLPAPER_DIR" "$HOME/Pictures" -maxdepth 3 \
        -not -path "*/Screenshots/*" \
        -not -path "*/Recordings/*" \
        -not -path "*/.git/*" \
        -type f \( -iname "*.jpg" -o -iname "*.png" -o -iname "*.webp" -o -iname "*.jpeg" \) 2>/dev/null | head -n 1
}

INTERACTIVE=1

if [ "$1" == "--init" ]; then
    INTERACTIVE=0
    if [ -f "$CURRENT_WALL_LINK" ]; then
        WALL=$(cat "$CURRENT_WALL_LINK" 2>/dev/null || echo "")
        if [ -z "$WALL" ] || [ ! -f "$WALL" ]; then
            WALL="$(find_default_wall)"
        fi
    else
        WALL="$(find_default_wall)"
    fi
    [ -z "$WALL" ] || [ ! -f "$WALL" ] && exit 0
elif [ -n "$1" ] && [ -f "$1" ]; then
    INTERACTIVE=0
    WALL="$(realpath "$1")"
else
    # Interactively pick wallpaper using visual Rofi thumbnail gallery
    declare -A WALL_MAP
    ENTRIES=""

    while IFS= read -r file; do
        if [ -f "$file" ]; then
            PARENT="$(basename "$(dirname "$file")")"
            BASE="$(basename "$file")"
            if [ "$PARENT" != "Pictures" ] && [ "$PARENT" != "wallpapers" ]; then
                NAME="${PARENT} / ${BASE}"
            else
                NAME="${BASE}"
            fi
            WALL_MAP["$NAME"]="$file"
            ENTRIES+="${NAME}\0icon\x1f${file}\n"
        fi
    done < <(find "$WALLPAPER_DIR" "$HOME/Pictures" -maxdepth 3 \
        -not -path "*/Screenshots/*" \
        -not -path "*/Recordings/*" \
        -not -path "*/.git/*" \
        -type f \( -iname "*.jpg" -o -iname "*.png" -o -iname "*.webp" -o -iname "*.jpeg" -o -iname "*.avif" \) 2>/dev/null | sort -u)

    if [ -z "$ENTRIES" ]; then
        exit 0
    fi

    THEME_PATH="$HOME/.config/rofi/wallpaper.rasi"
    ROFI_ARGS=(-dmenu -i -p "󰸉 Wallpapers" -show-icons)
    if [ -f "$THEME_PATH" ]; then
        ROFI_ARGS+=(-theme "$THEME_PATH")
    fi

    CHOSEN=$(printf "%b" "$ENTRIES" | rofi "${ROFI_ARGS[@]}")

    if [ -z "$CHOSEN" ]; then
        exit 0
    fi

    WALL="${WALL_MAP[$CHOSEN]}"
    if [ -z "$WALL" ] || [ ! -f "$WALL" ]; then
        if [ -f "$CHOSEN" ]; then
            WALL="$CHOSEN"
        else
            exit 0
        fi
    fi
fi

# Save current wallpaper path
echo "$WALL" > "$CURRENT_WALL_LINK"

# Sync active wallpaper to SDDM login screen
if [ -d /var/lib/sddm-theme ] && [ -w /var/lib/sddm-theme ]; then
    case "${WALL,,}" in
        *.jpg|*.jpeg|*.png)
            cp -f "$WALL" /var/lib/sddm-theme/wallpaper.jpg 2>/dev/null || true
            ;;
        *)
            if command -v magick >/dev/null 2>&1; then
                magick "$WALL" /var/lib/sddm-theme/wallpaper.jpg 2>/dev/null || cp -f "$WALL" /var/lib/sddm-theme/wallpaper.jpg 2>/dev/null || true
            else
                cp -f "$WALL" /var/lib/sddm-theme/wallpaper.jpg 2>/dev/null || true
            fi
            ;;
    esac
    chmod 0644 /var/lib/sddm-theme/wallpaper.jpg 2>/dev/null || true
fi

# Set wallpaper with smooth transition
if command -v awww >/dev/null 2>&1; then
    if ! pgrep -f "awww-daemon" > /dev/null; then
        awww-daemon &
        sleep 0.2
    fi
    awww img "$WALL" --transition-type grow --transition-pos 0.5,0.5 --transition-step 90 --transition-fps 60 2>/dev/null || true
elif command -v wayle >/dev/null 2>&1; then
    wayle wallpaper set "$WALL" 2>/dev/null || true
fi

# Generate & apply dynamic dark color palette from wallpaper via Matugen
if command -v matugen >/dev/null 2>&1; then
    SAT="0.5"
    if command -v magick >/dev/null 2>&1; then
        SAT=$(magick "$WALL" -resize 50x50 -colorspace HSL -channel g -separate +channel -format "%[fx:mean]" info: 2>/dev/null || echo "0.5")
    fi
    if awk "BEGIN {exit !($SAT < 0.05)}"; then
        matugen image "$WALL" -m dark -t scheme-monochrome --source-color-index 0 --fallback-color "#ffffff" >/dev/null 2>&1 || true
    else
        matugen image "$WALL" -m dark -t scheme-tonal-spot --source-color-index 0 --fallback-color "#89b4fa" >/dev/null 2>&1 || true
    fi
fi

if [ "$INTERACTIVE" -eq 1 ] && command -v notify-send >/dev/null 2>&1; then
    notify-send -a "Theme" -i "$WALL" "Wallpaper & Palette Updated" "$(basename "$WALL")" 2>/dev/null || true
fi
