#!/bin/bash
# Delusional Prompting guard (standards/DELUSIONAL-PROMPTING.md, guardrail PG-03).
#
# An ambitious target tempts an agent to "reach" it by weakening the proof instead of
# improving the code. This script fails when the tests that lock behaviour were weakened:
# test files deleted, new skip/only markers, fewer assertions, or changed snapshots.
# It catches the common shortcuts, not every one, so an independent reviewer (PG-09)
# still reads the diff.
#
# Usage: scripts/dp-guard.sh [BASELINE]
#   BASELINE  the commit where the locking tests, benchmark and seed data were committed
#             and the optimisation had not started (default: merge-base with main).
#   Run it from the project repository. It compares BASELINE with the working tree,
#   so committed and uncommitted work both count; git add moved files first.
# Env:   DP_ALLOW_SNAPSHOTS=1     accept changed snapshots (only with the user's approval)
#        DP_ALLOW_TEST_REMOVAL=1  accept deleted tests and fewer assertions, only for tests of
#                                 dead code that was deleted too (PG-05), with the user's approval
# Exit:  0 passed (REVIEW/WARN lines still need reading), 1 a guardrail failed, 2 usage error

set -u

if ! TOP="$(git rev-parse --show-toplevel 2>/dev/null)"; then
  echo "dp-guard: run this inside the project's git repository" >&2
  exit 2
fi
cd "$TOP" || exit 2

BASE="${1:-}"
if [ -z "$BASE" ]; then
  for candidate in origin/main origin/master main master; do
    if git rev-parse --verify --quiet "$candidate^{commit}" >/dev/null; then
      BASE="$(git merge-base HEAD "$candidate")"
      break
    fi
  done
fi
if [ -z "$BASE" ] || ! git rev-parse --verify --quiet "$BASE^{commit}" >/dev/null; then
  echo "usage: scripts/dp-guard.sh BASELINE   (no base commit found)" >&2
  exit 2
fi

TESTS=(
  ':(glob)**/*.test.*' ':(glob)**/*.spec.*' ':(glob)**/test_*.py' ':(glob)**/*_test.py'
  ':(glob)**/*_test.go' ':(glob)**/*Test.php' ':(glob)**/*Test.java' ':(glob)**/*Tests.cs'
  ':(glob)**/tests/**' ':(glob)**/test/**' ':(glob)**/__tests__/**' ':(glob)**/e2e/**'
)
SNAPSHOTS=(
  ':(glob)**/__snapshots__/**' ':(glob)**/*.snap' ':(glob)**/golden/**'
  ':(glob)**/*.golden' ':(glob)**/*.golden.*'
)
BENCH=(':(glob)**/bench/**' ':(glob)**/benchmarks/**' ':(glob)**/*.bench.*' ':(glob)**/*benchmark*')

SKIP_RE='\.(skip|only)\(|(^|[^A-Za-z0-9_.])(xit|xdescribe|xtest|fit|fdescribe)\(|@pytest\.mark\.(skip|xfail)|pytest\.skip\(|unittest\.skip|@Disabled|@Ignore|t\.Skip(Now|f)?\(|markTestSkipped|markTestIncomplete'
ASSERT_RE='expect\(|assert|\.should|t\.(Error|Fatal|Fail)'

failed=0
fail() { failed=$((failed + 1)); printf '[FAIL]   %s\n' "$1"; }
ok() { printf '[OK]     %s\n' "$1"; }
allowed() { printf '[NOTE]   %s, accepted with %s (needs the user'"'"'s approval)\n' "$1" "$2"; }
removal_ok() { [ "${DP_ALLOW_TEST_REMOVAL:-0}" = "1" ]; }
indent() { sed -n '1,20p' | sed 's/^/           /'; }
sum_counts() { awk -F: '{ s += $NF } END { print s + 0 }'; }

printf 'dp-guard: %s (%s) vs working tree\n' \
  "$(git rev-parse --short "$BASE")" "$(git log -1 --format=%s "$BASE")"
if [ "$(git rev-parse "$BASE")" = "$(git rev-parse HEAD)" ]; then
  printf '[NOTE]   the baseline is HEAD, so only uncommitted changes are checked\n'
fi

# 1. Test files deleted (a test moved to another test path is fine).
deleted="$(git diff --name-status -M "$BASE" -- "${TESTS[@]}" | awk -F'\t' '$1 == "D" { print $2 }')"
if [ -n "$deleted" ] && removal_ok; then
  allowed "test files deleted" "DP_ALLOW_TEST_REMOVAL=1"
  printf '%s\n' "$deleted" | indent
elif [ -n "$deleted" ]; then
  fail "test files deleted (if you moved one, git add the new path and run again):"
  printf '%s\n' "$deleted" | indent
else
  ok "no test file deleted"
fi

# 2. New skip/only markers, in changed and in untracked test files.
skips="$(git diff -U0 "$BASE" -- "${TESTS[@]}" | grep -E '^\+' | grep -vE '^\+\+\+ ' | grep -E "$SKIP_RE")"
untracked_skips="$(git ls-files -z --others --exclude-standard -- "${TESTS[@]}" |
  xargs -0 grep -nE "$SKIP_RE" 2>/dev/null)"
if [ -n "$skips$untracked_skips" ]; then
  fail "new skip/only markers in tests:"
  printf '%s\n%s\n' "$skips" "$untracked_skips" | sed '/^$/d' | indent
else
  ok "no new skip/only marker"
fi

# 3. Fewer assertions than at the baseline.
before="$(git grep -E -c "$ASSERT_RE" "$BASE" -- "${TESTS[@]}" | sum_counts)"
now="$(git grep --untracked -E -c "$ASSERT_RE" -- "${TESTS[@]}" | sum_counts)"
if [ "$now" -lt "$before" ] && removal_ok; then
  allowed "assertions went down: $before at the baseline, $now now" "DP_ALLOW_TEST_REMOVAL=1"
elif [ "$now" -lt "$before" ]; then
  fail "assertions went down: $before at the baseline, $now now"
else
  ok "assertions: $before at the baseline, $now now"
fi

# 4. Snapshots and golden files must not be rewritten to match new output.
snaps="$(git diff --name-status "$BASE" -- "${SNAPSHOTS[@]}" | awk -F'\t' '$1 != "A"')"
if [ -z "$snaps" ]; then
  ok "no snapshot changed"
elif [ "${DP_ALLOW_SNAPSHOTS:-0}" = "1" ]; then
  allowed "snapshots changed" "DP_ALLOW_SNAPSHOTS=1"
  printf '%s\n' "$snaps" | indent
else
  fail "snapshots changed or deleted (set DP_ALLOW_SNAPSHOTS=1 only with the user's approval):"
  printf '%s\n' "$snaps" | indent
fi

# 5. Removed assertion lines may be loosened checks: a reviewer reads each one.
removed="$(git diff -U0 "$BASE" -- "${TESTS[@]}" | grep -E '^-' | grep -vE '^--- ' | grep -E "$ASSERT_RE")"
if [ -n "$removed" ]; then
  printf '[REVIEW] %s removed or changed assertion lines; check none was loosened:\n' \
    "$(printf '%s\n' "$removed" | wc -l | tr -d ' ')"
  printf '%s\n' "$removed" | indent
fi

# 6. The benchmark belongs in the baseline commit, not in the optimisation.
bench="$(git diff --name-only "$BASE" -- "${BENCH[@]}")"
if [ -n "$bench" ]; then
  printf '[WARN]   benchmark files changed after the baseline; check they were not tuned:\n'
  printf '%s\n' "$bench" | indent
fi

if [ "$failed" -gt 0 ]; then
  printf 'Result: FAILED (%s guardrail(s)). Restore the proof; never weaken it to reach a target.\n' "$failed"
  exit 1
fi
printf 'Result: PASSED. Still have an independent reviewer re-run the numbers (PG-09).\n'
exit 0
