#!/usr/bin/env bash
# Create the four project-state files in the current directory.
set -eu

created=0
for f in STATE PLAN REVIEW DECISIONS; do
  if [ -e "$f.md" ]; then
    echo "skip $f.md (exists)"
  else
    printf '# %s\n' "$f" > "$f.md"
    echo "created $f.md"
    created=$((created + 1))
  fi
done

echo
if [ "$created" -gt 0 ]; then
  echo "Next: fill in STATE.md -- what the project is, where it is now, what is next."
else
  echo "All four files already present."
fi
