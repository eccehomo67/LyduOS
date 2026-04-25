#!/bin/bash

MUSIC_DIR=~/storage/music
mkdir -p "$MUSIC_DIR"

echo "🎵 LyduMusic Pro"

while true; do
    echo ""
    echo "Options:"
    echo "1) Download song (URL)"
    echo "2) Search song"
    echo "3) Play all"
    echo "4) Exit"

    read opt

    # ================= DOWNLOAD =================
    if [ "$opt" = "1" ]; then
        echo "Paste URL:"
        read url

        yt-dlp -x --audio-format mp3 \
        -o "$MUSIC_DIR/%(title)s.%(ext)s" "$url"

        echo "Download complete ✔"
    fi

    # ================= SEARCH =================
    if [ "$opt" = "2" ]; then
        echo "Search name:"
        read query

        echo ""
        echo "Results:"

        ls "$MUSIC_DIR" | grep -i "$query"

        echo ""
        echo "Type exact filename to play:"
        read file

        if [ -f "$MUSIC_DIR/$file" ]; then
            mpv "$MUSIC_DIR/$file"
        else
            echo "File not found"
        fi
    fi

    # ================= PLAY ALL =================
    if [ "$opt" = "3" ]; then
        mpv "$MUSIC_DIR"/*
    fi

    # ================= EXIT =================
    if [ "$opt" = "4" ]; then
        echo "Closing LyduMusic..."
        break
    fi

done
