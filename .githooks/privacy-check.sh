#!/usr/bin/env bash
# Shared privacy check used by the pre-commit and commit-msg hooks.
#
# This repository is public. This script refuses content that matches either:
#   1. Generic patterns committed below (email addresses, phone numbers), or
#   2. Personal patterns kept in a PRIVATE file outside this repository.
#
# The private file is never committed: a list of the things you want to keep
# out of a public repo is itself exactly the thing you want to keep out.
#
# Default private file location (override with PRIVACY_PATTERNS_FILE):
#   $HOME/.config/meowakin/private-patterns.txt
#
# Format: one literal string per line, matched case-insensitively.
# Blank lines and lines starting with # are ignored.

PRIVATE_PATTERNS="${PRIVACY_PATTERNS_FILE:-$HOME/.config/meowakin/private-patterns.txt}"

# Generic patterns (extended regex). Safe to publish: they describe shapes,
# not anyone's actual details.
GENERIC_PATTERNS=(
  # Email addresses
  '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}'
  # North American phone numbers: 555-123-4567, (555) 123-4567, +1 555.123.4567
  '(\+?1[ .-]?)?\(?[0-9]{3}\)?[ .-][0-9]{3}[ .-][0-9]{4}'
)

# Matches of the generic patterns that are fine to publish.
ALLOWED_PATTERNS=(
  '@users\.noreply\.github\.com'
  'noreply@anthropic\.com'
  'git@github\.com'
)

# Prints a refusal message and exits non-zero if the private patterns file
# is missing. Failing closed means a new clone or a new machine cannot
# silently commit without the personal checks in place.
require_private_patterns() {
  if [ ! -f "$PRIVATE_PATTERNS" ]; then
    echo "privacy-check: private patterns file not found:" >&2
    echo "  $PRIVATE_PATTERNS" >&2
    echo "Create it (see .githooks/README.md), then try again. Nothing was checked." >&2
    exit 1
  fi
}

# Reads text on stdin and prints any lines that match a blocked pattern,
# prefixed with the label given as $1. Returns 1 if anything matched.
scan_text() {
  label="$1"
  text="$(cat)"
  found=0

  # Private literal patterns: strip comments and blank lines first,
  # because an empty pattern would match every line.
  cleaned="$(grep -v -e '^[[:space:]]*#' -e '^[[:space:]]*$' "$PRIVATE_PATTERNS" | tr -d '\r')"
  if [ -n "$cleaned" ]; then
    hits="$(printf '%s\n' "$text" | grep -i -F -f <(printf '%s\n' "$cleaned"))"
    if [ -n "$hits" ]; then
      echo "privacy-check: $label matches a private pattern:" >&2
      printf '%s\n' "$hits" | sed 's/^/    /' >&2
      found=1
    fi
  fi

  # Generic patterns, minus the allowed exceptions.
  for pattern in "${GENERIC_PATTERNS[@]}"; do
    hits="$(printf '%s\n' "$text" | grep -E -o -e "$pattern")"
    for allow in "${ALLOWED_PATTERNS[@]}"; do
      hits="$(printf '%s\n' "$hits" | grep -v -E -e "$allow")"
    done
    if [ -n "$hits" ]; then
      echo "privacy-check: $label looks like it contains contact details:" >&2
      printf '%s\n' "$hits" | sed 's/^/    /' >&2
      found=1
    fi
  done

  return $found
}
