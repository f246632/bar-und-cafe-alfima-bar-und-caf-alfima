#!/bin/bash

# Helper script to add remaining 9 URLs to the download script
# Usage: Paste your 9 URLs when prompted

echo "=================================="
echo "Add Remaining 9 Image URLs"
echo "=================================="
echo ""
echo "This script will help you add the remaining 9 URLs to download_all_images.sh"
echo ""
echo "Paste your URLs below (one per line, press Ctrl+D when done):"
echo ""

# Read URLs from stdin
urls=()
while IFS= read -r line; do
    if [ -n "$line" ]; then
        urls+=("$line")
    fi
done

if [ ${#urls[@]} -eq 0 ]; then
    echo "No URLs provided. Exiting."
    exit 1
fi

echo ""
echo "Received ${#urls[@]} URLs"
echo ""

# Generate curl commands
counter=3
for url in "${urls[@]}"; do
    # Convert URL to high-res version if needed
    high_res_url=$(echo "$url" | sed 's/=w[0-9]*-h[0-9]*-k-no/=w1920-h1080-k-no/')

    echo "echo \"Downloading image $counter/11...\"" >> temp_urls.txt
    echo "curl -L -o \"source-$(printf '%02d' $counter).jpg\" \"$high_res_url\"" >> temp_urls.txt
    echo "" >> temp_urls.txt

    counter=$((counter + 1))
done

echo "Generated download commands. Review temp_urls.txt and add to download_all_images.sh"
echo ""
echo "To add them automatically, run:"
echo "  cat temp_urls.txt >> download_all_images.sh"
