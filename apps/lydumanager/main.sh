#!/bin/bash

DIR=$HOME
echo "📁 LyduManager (File System Explorer)"

while true; do

    echo ""
    echo "Current directory: $DIR"
    echo "--------------------------------"
    ls -la "$DIR"
    echo "--------------------------------"

    echo "Commands:"
    echo "cd <dir> | open <file> | mkdir <name>"
    echo "rm <file> | cp <file> <dest> | mv <file> <dest>"
    echo "touch <file> | exit"

    read cmd args1 args2

    # ================= EXIT =================
    if [ "$cmd" = "exit" ]; then
        break
    fi

    # ================= CD =================
    if [ "$cmd" = "cd" ]; then
        if [ -d "$args1" ]; then
            DIR="$args1"
        else
            echo "Directory not found"
        fi
    fi

    # ================= OPEN =================
    if [ "$cmd" = "open" ]; then
        nano "$DIR/$args1"
    fi

    # ================= MKDIR =================
    if [ "$cmd" = "mkdir" ]; then
        mkdir "$DIR/$args1"
    fi

    # ================= TOUCH =================
    if [ "$cmd" = "touch" ]; then
        touch "$DIR/$args1"
    fi

    # ================= RM =================
    if [ "$cmd" = "rm" ]; then
        rm -rf "$DIR/$args1"
    fi

    # ================= COPY =================
    if [ "$cmd" = "cp" ]; then
        cp -r "$DIR/$args1" "$args2"
    fi

    # ================= MOVE =================
    if [ "$cmd" = "mv" ]; then
        mv "$DIR/$args1" "$args2"
    fi

done
