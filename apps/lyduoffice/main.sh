#!/bin/bash

echo "📄 LyduOffice Suite"

echo "Choose option:"
echo "1) Create DOCX"
echo "2) Create XLSX"
echo "3) Create PPTX"

read opt

DIR=~/storage/documents
mkdir -p "$DIR"

# ================= DOCX =================
if [ "$opt" = "1" ]; then
    echo "Enter filename:"
    read name

    FILE="$DIR/$name.docx"

    cat > "$FILE" <<EOF
PK
This is a basic DOCX placeholder created by LyduOffice.
EOF

    echo "DOCX created: $FILE"
fi

# ================= XLSX =================
if [ "$opt" = "2" ]; then
    echo "Enter filename:"
    read name

    FILE="$DIR/$name.xlsx"

    cat > "$FILE" <<EOF
PK
LyduOffice Spreadsheet placeholder
EOF

    echo "XLSX created: $FILE"
fi

# ================= PPTX =================
if [ "$opt" = "3" ]; then
    echo "Enter filename:"
    read name

    FILE="$DIR/$name.pptx"

    cat > "$FILE" <<EOF
PK
LyduOffice Presentation placeholder
EOF

    echo "PPTX created: $FILE"
fi
