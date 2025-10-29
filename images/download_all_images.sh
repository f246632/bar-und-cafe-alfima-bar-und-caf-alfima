#!/bin/bash

# Download script for Bar und Café Alfima images
# Add all 11 image URLs here and run this script to download them all

BASE_DIR="/Users/m./berlinwebsites/335_Bar und Caf'e Alfima bar_und_caf_alfima/images"
SOURCE_DIR="$BASE_DIR/source"

cd "$SOURCE_DIR"

echo "Downloading images from Google Photos..."
echo "========================================"

# URL 1 - Small version (408x306)
echo "Downloading image 1/11 (thumbnail quality)..."
curl -L -o "source-01.jpg" "https://lh3.googleusercontent.com/gps-cs-s/AC9h4npCTU0vofc3wJ23suqvttOsBu_3VmwyifeCPp-cOrnA7PZEIN7QvrSMUBZ9A7DxD11fUl9SQ5x99UFRUYAA0l587iDNgTrmz84V1tZt5Tv5RfMbnKR4zTBAD5KX_5Z60ij6BLJXPw=w408-h306-k-no"

# URL 2 - Full HD version (1920x1080)
echo "Downloading image 2/11 (full quality)..."
curl -L -o "source-02.jpg" "https://lh3.googleusercontent.com/gps-cs-s/AC9h4npCTU0vofc3wJ23suqvttOsBu_3VmwyifeCPp-cOrnA7PZEIN7QvrSMUBZ9A7DxD11fUl9SQ5x99UFRUYAA0l587iDNgTrmz84V1tZt5Tv5RfMbnKR4zTBAD5KX_5Z60ij6BLJXPw=w1920-h1080-k-no"

# Add remaining 9 URLs here in the format:
# echo "Downloading image 3/11..."
# curl -L -o "source-03.jpg" "YOUR_URL_HERE"

# ... continue for all 11 images

echo ""
echo "========================================"
echo "Download complete!"
echo "Images saved to: $SOURCE_DIR"
echo ""
echo "To optimize images, run:"
echo "  ./optimize_images.sh"
