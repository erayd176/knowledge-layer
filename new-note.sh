#!/usr/bin/env bash
set -euo pipefail

KB="$HOME/Desktop/kb"

declare -A FOLDER=(
  [concept]=notes [tool]=notes
  [paper]=papers  [source]=sources [map]=maps
  [inbox]=inbox
)

RESULT=$(zenity --forms \
  --title="New Knowledge Note" \
  --text=" " \
  --add-entry="Title" \
  --add-combo="Type" \
  --combo-values="concept|tool|paper|source|map|inbox" \
  --separator=$'\t' \
  --width=380 2>/dev/null) || exit 0

TITLE=$(cut -f1 <<< "$RESULT")
TYPE=$(cut  -f2 <<< "$RESULT")

[[ -z "$TITLE" || -z "$TYPE" ]] && exit 0

DATE=$(date +%Y-%m-%d)
SLUG=$(echo "$TITLE" | tr '[:upper:]' '[:lower:]' \
       | sed 's/[^a-z0-9]\+/-/g' | sed 's/^-\|-$//g')
DEST="$KB/${FOLDER[$TYPE]}/$DATE-$SLUG.md"

cp "$KB/templates/$TYPE.md" "$DEST"
sed -i "s/^title: \"\"$/title: \"$TITLE\"/" "$DEST"
sed -i "s/YYYY-MM-DD/$DATE/" "$DEST"

/usr/bin/code "$DEST"
