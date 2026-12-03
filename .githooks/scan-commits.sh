#!/usr/bin/env bash
# Scans every commit selected by the given `git rev-list` arguments:
# the lines each commit adds, the files it adds, and its message.
# Used by the pre-push hook and by the CI workflow.
#
# Example: .githooks/scan-commits.sh main --not --remotes=origin

. "$(git rev-parse --show-toplevel)/.githooks/privacy-check.sh"
require_private_patterns

blocked_name_regex='(resume|r[eé]sum[eé]|(^|[/_. -])cv([/_. -]|$))|\.(pdf|docx?|odt|rtf|pages)$'
status=0

for c in $(git rev-list --reverse "$@"); do
  short="$(git rev-parse --short "$c")"

  # Compare with the first parent. A root commit is compared with nothing.
  if git rev-parse -q --verify "$c^" >/dev/null; then
    base="$c^"
  else
    base="$(git hash-object -t tree /dev/null)"
  fi

  names="$(git diff --name-only --diff-filter=ACR "$base" "$c" | grep -i -E "$blocked_name_regex")"
  if [ -n "$names" ]; then
    echo "privacy-check: commit $short adds resume-like or unscannable files:" >&2
    printf '%s\n' "$names" | sed 's/^/    /' >&2
    status=1
  fi

  while IFS= read -r -d '' file; do
    [ "$file" = ".githooks/privacy-check.sh" ] && continue
    git diff -U0 --no-color --no-ext-diff "$base" "$c" -- "$file" \
      | grep '^+' | grep -v '^+++' | cut -c2- \
      | scan_text "commit $short, $file" || status=1
  done < <(git diff --name-only -z --diff-filter=ACMR "$base" "$c")

  git log -1 --format=%B "$c" | scan_text "commit $short message" || status=1
done

exit $status
