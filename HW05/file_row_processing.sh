#!/bin/bash
set -e

input_text=mobydick.txt
rows_file=rows.txt
output_file=post_processing_file.txt

: > "$output_file"
count=0
while read -r row; do
    [ -z "$row" ] && continue
    line=$(sed -n "${row}p" "$input_text")
    echo "${row}: ${line}"
    echo "${row}: ${line}" >> "$output_file"
    count=$((count + 1))
done < "$rows_file"

echo "processed ${count} rows"
