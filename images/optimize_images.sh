#!/bin/bash

# Image optimization script for Bar und Café Alfima
# This script creates hero images, gallery images, and thumbnails

BASE_DIR="/Users/m./berlinwebsites/335_Bar und Caf'e Alfima bar_und_caf_alfima/images"
SOURCE_DIR="$BASE_DIR/source"
OPTIMIZED_DIR="$BASE_DIR/optimized"
THUMB_DIR="$BASE_DIR/thumbnails"

# Create directories if they don't exist
mkdir -p "$OPTIMIZED_DIR" "$THUMB_DIR"

# Counter for naming
counter=1
hero_counter=1

echo "Starting image optimization..."
echo "================================"

# Process each image in source directory
for img in "$SOURCE_DIR"/*.jpg; do
    if [ -f "$img" ]; then
        filename=$(basename "$img")
        echo "Processing: $filename"

        # Get image dimensions
        dimensions=$(identify -format "%wx%h" "$img")
        width=$(echo $dimensions | cut -d'x' -f1)
        height=$(echo $dimensions | cut -d'x' -f2)

        echo "  Original size: ${width}x${height}"

        # Determine if image is suitable for hero (wider/larger images)
        if [ $width -ge 1200 ] && [ $height -ge 800 ]; then
            # Create hero image (1920x1080, high quality)
            hero_name=$(printf "hero-%d.jpg" $hero_counter)
            echo "  → Creating hero image: $hero_name"
            convert "$img" -resize 1920x1080^ -gravity center -extent 1920x1080 -quality 90 "$OPTIMIZED_DIR/$hero_name"
            hero_counter=$((hero_counter + 1))
        fi

        # Create gallery image (1200x800)
        gallery_name=$(printf "gallery-%02d.jpg" $counter)
        echo "  → Creating gallery image: $gallery_name"
        convert "$img" -resize 1200x800^ -gravity center -extent 1200x800 -quality 85 "$OPTIMIZED_DIR/$gallery_name"

        # Create thumbnail (400x300)
        thumb_name=$(printf "thumb-%02d.jpg" $counter)
        echo "  → Creating thumbnail: $thumb_name"
        convert "$img" -resize 400x300^ -gravity center -extent 400x300 -quality 80 "$THUMB_DIR/$thumb_name"

        counter=$((counter + 1))
        echo ""
    fi
done

echo "================================"
echo "Optimization complete!"
echo "Hero images: $((hero_counter - 1))"
echo "Gallery images: $((counter - 1))"
echo "Thumbnails: $((counter - 1))"
echo ""
echo "Files saved to:"
echo "  - Optimized/Hero: $OPTIMIZED_DIR"
echo "  - Thumbnails: $THUMB_DIR"
