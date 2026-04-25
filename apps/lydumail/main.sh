#!/bin/bash

MAIL_DIR=~/LyduOSbeta/system/mail
mkdir -p "$MAIL_DIR"

SERVER="https://example.com/mail"

echo "📧 LyduMail Client"

while true; do

    echo ""
    echo "1) Send mail"
    echo "2) Inbox"
    echo "3) Exit"

    read opt

    # ================= SEND =================
    if [ "$opt" = "1" ]; then

        echo "To:"
        read to

        echo "Message (max 500 chars):"
        read msg

        len=${#msg}

        if [ $len -gt 500 ]; then
            echo "❌ Message too long ($len chars)"
            continue
        fi

        file="$MAIL_DIR/mail_$(date +%s).txt"

        echo "TO: $to" > "$file"
        echo "MSG: $msg" >> "$file"

        # simulación de envío
        curl -s -X POST "$SERVER" \
            -d "to=$to&msg=$msg" > /dev/null

        echo "✔ Mail sent (local saved)"
    fi

    # ================= INBOX =================
    if [ "$opt" = "2" ]; then
        echo "📬 Inbox:"
        ls "$MAIL_DIR"
        echo ""
        cat "$MAIL_DIR"/*
    fi

    # ================= EXIT =================
    if [ "$opt" = "3" ]; then
        echo "Closing LyduMail..."
        break
    fi

done
