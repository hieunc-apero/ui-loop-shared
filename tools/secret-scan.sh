#!/bin/sh
# Blocks keys and tokens from leaving the machine through git. Run as a pre-commit hook in the
# engine repo and the data repo (setup/install.sh writes it), or by hand:
#   sh tools/secret-scan.sh          staged changes (what the next commit would add)
#   sh tools/secret-scan.sh --all    every tracked file
# Prints file:line with the match cut to its first 6 characters; never the key itself.
# Exit 1 when anything matches. A false positive: reword the line; do not bypass with --no-verify.
PAT='figd_[A-Za-z0-9_-]{20,}|gh[pousr]_[A-Za-z0-9]{30,}|github_pat_[A-Za-z0-9_]{30,}|sk-ant-[A-Za-z0-9_-]{20,}|sk-[A-Za-z0-9]{32,}|AKIA[0-9A-Z]{16}|xox[abprs]-[A-Za-z0-9-]{10,}|[MN][A-Za-z0-9_-]{23}\.[A-Za-z0-9_-]{6}\.[A-Za-z0-9_-]{27,}|discord(app)?\.com/api/webhooks/[0-9]+/[A-Za-z0-9_-]{20,}|-----BEGIN [A-Z ]*PRIVATE KEY-----|AIza[0-9A-Za-z_-]{35}'
if [ "$1" = "--all" ]; then
  hits=$(git grep -nIE "$PAT" -- . 2>/dev/null)
else
  hits=$(git diff --cached -U0 --no-color | awk '
    /^\+\+\+ b\//{f=substr($0,7)} /^@@/{split($3,a,/[+,]/);n=a[2]-1}
    /^\+[^+]/{n++; print f":"n":"substr($0,2)} /^ /{n++}' | grep -E "$PAT")
fi
[ -z "$hits" ] && exit 0
echo "secret-scan: possible key or token — commit blocked:" >&2
printf '%s\n' "$hits" | sed -E "s#($PAT)#<KEY>#g" | cut -c1-160 >&2
echo "Move it to an environment variable (docs/security.md) and stage again." >&2
exit 1
