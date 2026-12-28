#!/usr/bin/env bash
# Checks the harness manifest against every place that repeats harness names and
# paths: both installers, both uninstallers, the README table, and the
# installation guide table. The manifest is the single source of truth.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
MANIFEST="$ROOT/harnesses.txt"
failures=0

fail() { echo "FAIL: $1" >&2; failures=$((failures + 1)); }

test -f "$MANIFEST" || { echo "FAIL: missing harness manifest: $MANIFEST" >&2; exit 1; }

installer_names="$(grep -h '^HARNESS_NAMES=' "$ROOT/skill-install.sh" "$ROOT/skill-uninstall.sh")"
validate_sets="$(grep -h 'ValidateSet(' "$ROOT/skill-install.ps1" "$ROOT/skill-uninstall.ps1")"
readme="$ROOT/README.md"
install_doc="$ROOT/docs/installation.md"

count=0
while IFS='|' read -r id display project global global_doc aliases; do
  case "$id" in ''|\#*) continue ;; esac
  count=$((count + 1))

  # Every id and alias must be accepted by all four scripts.
  for name in $id $(echo "$aliases" | tr ',' ' '); do
    [ -z "$name" ] && continue
    case " $installer_names " in
      *" $name "*|*" $name\""*) ;;
      *) printf '%s' "$installer_names" | grep -q "[ \"]$name[ \"]" || fail "Bash scripts do not accept harness '$name'" ;;
    esac
    printf '%s' "$validate_sets" | grep -q "\"$name\"" || fail "PowerShell scripts do not accept harness '$name'"
  done

  # The README table row must carry both the project and the user-level path.
  row="$(grep -F "| $display |" "$readme" || true)"
  if [ -z "$row" ]; then
    fail "README has no table row for harness '$display'"
  else
    case "$row" in *"$project"*) ;; *) fail "README row for '$display' is missing project path '$project'" ;; esac
    case "$row" in *"$global"*) ;; *) fail "README row for '$display' is missing user-level path '$global'" ;; esac
  fi

  # The installation guide's global table must carry the documented global path.
  doc_row="$(grep -F "| $display |" "$install_doc" || true)"
  if [ -z "$doc_row" ]; then
    fail "docs/installation.md has no table row for harness '$display'"
  else
    case "$doc_row" in *"$global_doc"*) ;; *) fail "docs/installation.md row for '$display' is missing global path '$global_doc'" ;; esac
  fi
done < "$MANIFEST"

[ "$count" -gt 0 ] || fail "harness manifest contains no harness rows"

# The prose harness count must match the manifest.
case "$count" in
  10) word=ten ;; 11) word=eleven ;; 12) word=twelve ;; 13) word=thirteen ;; 14) word=fourteen ;;
  *) word="" ;;
esac
if [ -z "$word" ]; then
  fail "no number word mapped for $count harnesses; extend this test"
else
  for f in "$readme" "$install_doc"; do
    grep -q "$word harnesses" "$f" || fail "$(basename "$f") does not say '$word harnesses' for the $count harnesses in the manifest"
  done
fi

if [ "$failures" -ne 0 ]; then
  echo "Harness manifest checks failed: $failures" >&2
  exit 1
fi
echo "Harness manifest checks passed ($count harnesses)."
