#!/bin/bash

SERVER="https://example.com/chat"  # luego puedes cambiarlo
ROOM="general"

echo "💬 LyduChat Client"
echo "Room: $ROOM"

HISTORY=~/LyduOSbeta/system/chat_history.txt
mkdir -p ~/LyduOSbeta/system

while true; do

    echo ""
    echo "1) Send message"
    echo "2) Check messages"
    echo "3) Exit"

    read opt

    # ================= SEND =================
    if [ "$opt" = "1" ]; then
        echo "Message:"
        read msg

        echo "You: $msg" >> "$HISTORY"

        # simulación de envío a servidor
        curl -s -X POST "$SERVER" \
            -d "room=$ROOM&msg=$msg" > /dev/null

        echo "✔ Sent"
    fi

    # ================= RECEIVE =================
    if [ "$opt" = "2" ]; then

        echo "📨 Messages:"

        # modo local (demo)
        if [ -f "$HISTORY" ]; then
            tail -n 20 "$HISTORY"
        else
            echo "No messages"
        fi

        # intento de sync con server (si existe)
        curl -s "$SERVER?room=$ROOM" 2>/dev/null | head -n 20
    fi

    # ================= EXIT =================
    if [ "$opt" = "3" ]; then
        echo "Closing LyduChat..."
        break
    fi

done
