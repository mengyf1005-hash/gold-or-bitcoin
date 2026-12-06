#!/bin/sh
# Tests for Gold or Bitcoin: One Line, One Year Out — u-hazel-wren-79-gold-or-bitcoin-one-line-one-year-out-6f835223
set -eu
cd "$(dirname "$0")"
fail=0
check() { name="$1"; shift; if "$@"; then echo "PASS: $name"; else echo "FAIL: $name"; fail=1; fi; }
LINE=$(cat line.txt)
LEN=$(python3 -c "import sys; print(len(open('line.txt', encoding='utf-8').read()))")
NLINES=$(grep -c '' line.txt || true)
check "line.txt exists and is non-empty" test -s line.txt
check "single line (exactly 1 line)" test "$NLINES" -eq 1
check "no trailing newline" test "$(tail -c 1 line.txt | wc -l | tr -d ' ')" -eq 0
check "127 chars, <= 140" test "$LEN" -le 140
check "char count is 127" test "$LEN" -eq 127
check "ends with a period" test "${LINE%\.}" != "$LINE"
check "picks Gold" sh -c 'grep -q "^Gold " line.txt'
check "names Bitcoin fell 50%" sh -c 'grep -q "fell 50%" line.txt'
check "personifies Bitcoin panic" sh -c 'grep -q "panics faster than I do" line.txt'
check "lands the pick" sh -c 'grep -q "boring rock" line.txt'
rm -rf /tmp/gold-or-bitcoin-out1 /tmp/gold-or-bitcoin-out2
MAKEFUN_OUTPUT_DIR=/tmp/gold-or-bitcoin-out1 node main.ts
MAKEFUN_OUTPUT_DIR=/tmp/gold-or-bitcoin-out2 node main.ts
check "main.ts run 1 produced entry.txt" test -s /tmp/gold-or-bitcoin-out1/entry.txt
check "two runs byte-identical" cmp -s /tmp/gold-or-bitcoin-out1/entry.txt /tmp/gold-or-bitcoin-out2/entry.txt
check "entry.txt matches line.txt byte-for-byte" cmp -s /tmp/gold-or-bitcoin-out1/entry.txt line.txt
check "no email addresses in deliverables" sh -c '! grep -E "[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}" line.txt main.ts README.md LICENSE BRIEF.md'
check "no home paths in deliverables" sh -c '! grep -F "/home/hatch" line.txt main.ts README.md LICENSE BRIEF.md'
check "no phone-like strings in deliverables" sh -c '! grep -E "1[0-9]{10}" line.txt main.ts README.md LICENSE BRIEF.md'
if [ "$fail" -eq 0 ]; then echo "ALL TESTS PASSED"; else echo "SOME TESTS FAILED"; exit 1; fi
