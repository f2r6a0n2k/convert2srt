#!/bin/bash

FILE="$1"
MODEL="${2:-base}"

if [ ! -f "$FILE" ]; then
    kdialog --error "Datei nicht gefunden: $FILE"
    exit 1
fi

# If not running in a terminal, launch in konsole
if [ ! -t 0 ]; then
    konsole --hold -e "$0" "$FILE" "$MODEL"
    exit $?
fi

DIR=$(dirname "$FILE")
NAME=$(basename "$FILE")
OUTNAME="${NAME%.*}"

echo "============================================"
echo " Whisper SRT Konvertierung"
echo "============================================"
echo ""
echo "Datei:  $FILE"
echo "Modell: $MODEL"
echo "Ziel:   $DIR/${OUTNAME}.srt"
echo ""

whisper "$FILE" --model "$MODEL" --language de --output_format srt --output_dir "$DIR"

echo ""
echo "============================================"
echo " FERTIG – SRT erstellt: ${OUTNAME}.srt"
echo "============================================"
echo ""
echo "Fenster schließen zum Beenden."
read -n1
