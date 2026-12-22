#!/bin/sh
# What changed today (or on a given day) across every repo the workflows live in.
#   sh tools/daily-summary.sh                 today
#   sh tools/daily-summary.sh 2026-12-22      that day
#   sh tools/daily-summary.sh --save          today, and append it to ~/.ui-loop/daily/<YYYY-MM>.md
# Repos: this engine, the data folder ~/.ui-loop, plus one path per line in ~/.ui-loop/repos.txt.
# Prints per repo: commits (time + subject), files touched; then the USELOG runs of the day.
REPO=$(cd "$(dirname "$0")/.." && pwd -P)
DATA="$HOME/.ui-loop"
SAVE=no; DAY=$(date +%F)
for a in "$@"; do case "$a" in --save) SAVE=yes ;; *) DAY="$a" ;; esac; done
NEXT=$(date -d "$DAY +1 day" +%F 2>/dev/null || date -j -v+1d -f %F "$DAY" +%F)
out() {
  echo "## $DAY"
  { echo "$REPO"; echo "$DATA"; [ -f "$DATA/repos.txt" ] && grep -v '^\s*#' "$DATA/repos.txt"; } | while IFS= read -r r; do
    [ -d "$r/.git" ] || continue
    n=$(git -C "$r" log --since="$DAY 00:00" --until="$NEXT 00:00" --oneline | wc -l | tr -d ' ')
    [ "$n" = 0 ] && continue
    f=$(git -C "$r" log --since="$DAY 00:00" --until="$NEXT 00:00" --name-only --format= | sort -u | grep -c .)
    echo; echo "### $(basename "$r") — $n commit, $f file"
    git -C "$r" log --since="$DAY 00:00" --until="$NEXT 00:00" --reverse --format='- %ad %s' --date=format:%H:%M | cut -c1-160
  done
  if [ -f "$DATA/USELOG.md" ]; then
    runs=$(grep -c "^## $DAY" "$DATA/USELOG.md")
    echo; echo "### Lượt ui-loop trong ngày: $runs"
    grep "^## $DAY" "$DATA/USELOG.md" | sed 's/^## /- /' | cut -c1-140
  fi
}
if [ "$SAVE" = yes ]; then
  mkdir -p "$DATA/daily"; f="$DATA/daily/$(echo "$DAY" | cut -c1-7).md"
  grep -q "^## $DAY\$" "$f" 2>/dev/null && { echo "đã có $DAY trong $f"; exit 0; }
  { out; echo; } >> "$f"; echo "đã ghi $f"
else out; fi
