#!/bin/zsh
# Refuses to publish while placeholders or personal details remain.
cd "$(dirname "$0")"
fail=0
grep -n 'data-todo\|TODO' *.html && { echo "BLOCKED: TODO placeholder(s) remain (support email)"; fail=1; }
grep -n -i -E '@gmail\.com|sohal|kerala|family|dad|uncle' *.html && { echo "BLOCKED: personal detail found"; fail=1; }
[[ $fail == 0 ]] && echo "OK to publish"
exit $fail
