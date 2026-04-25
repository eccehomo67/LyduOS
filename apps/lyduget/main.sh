#!/bin/bash

DOWNLOAD_DIR=~/storage/downloads
mkdir -p "$DOWNLOAD_DIR"

echo "🌐 LyduGet Downloader"

echo "Enter URL:"
read url

echo "Optional filename (press enter for auto):"
read name

# ================= AUTO NAME =================
if [ -z "$name" ]; then
    name=$(basename "$url")
fi

FILE="$DOWNLOAD_DIR/$name"

echo "Downloading..."
echo "From: $url"
echo "To: $FILE"

# ================= DOWNLOAD =================
curl -L --fail --retry 3 -o "$FILE" "$url"

# ================= CHECK =================
if [ $? -eq 0 ]; then
    echo "✔ Download complete: $FILE"
else
    echo "❌ Download failed"
fi
