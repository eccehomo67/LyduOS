#!/bin/bash

source ~/LyduOSbeta/system/version.cfg

echo "=============================="
echo "        MyLydu Panel"
echo "=============================="

# ================= SISTEMA =================
echo ""
echo "🧠 System Info"
echo "----------------------"
echo "$LYDU_NAME"
echo "$LYDU_VERSION"
echo "$LYDU_CODENAME"
echo "User: $(whoami)"
echo "Release: Stable"
echo "Build: $LYDU_BUILD"

# detectar termux
if [[ $PREFIX == *com.termux* ]]; then
    echo "Environment: Termux ✔"
else
    echo "Environment: Unknown"
fi

# ================= APPS =================
echo ""
echo "📦 Installed Apps"
echo "----------------------"
ls "$APPS"

# ================= STORAGE =================
echo ""
echo "💾 Storage"
echo "----------------------"
du -sh "$BASE" 2>/dev/null

# ================= CPU =================
echo ""
echo "⚡ CPU Info"
echo "----------------------"
grep "model name" /proc/cpuinfo | head -n 1 2>/dev/null

# ================= RAM =================
echo ""
echo "🧮 RAM Info"
echo "----------------------"
grep "MemTotal" /proc/meminfo 2>/dev/null

echo ""
echo "=============================="
echo "Press enter to exit..."
read
