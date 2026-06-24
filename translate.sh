#!/bin/bash

# translate-en2zh.sh - Translate English file to Chinese using translate-shell
# Usage: ./translate-en2zh.sh <input-file> [output-file]

INPUT_FILE="$1"
OUTPUT_FILE="${2:-${1%.txt}-zh.txt}"

if [ -z "$INPUT_FILE" ]; then
    echo "Usage: $0 <input-file> [output-file]"
    exit 1
fi

if [ ! -f "$INPUT_FILE" ]; then
    echo "Error: File '$INPUT_FILE' not found"
    exit 1
fi

echo "Translating $INPUT_FILE -> $OUTPUT_FILE"

# Read file line by line and translate
> "$OUTPUT_FILE"

while IFS= read -r line || [ -n "$line" ]; do
    if [ -z "$line" ]; then
        echo "" >> "$OUTPUT_FILE"
    else
        # Translate line and append to output file
        translated=$(echo "$line" | trans -b en:zh)
        echo "$translated" >> "$OUTPUT_FILE"
    fi
done < "$INPUT_FILE"

echo "Done! Output saved to $OUTPUT_FILE"
