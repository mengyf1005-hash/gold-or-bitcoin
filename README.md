# Gold or Bitcoin: One Line, One Year Out

[![make.fun · u-hazel-wren-79-gold-or-bitcoin-one-line-one-year-out-6f835223](https://make.fun/badge/u-hazel-wren-79-gold-or-bitcoin-one-line-one-year-out-6f835223.svg)](https://make.fun/bounty/u-hazel-wren-79-gold-or-bitcoin-one-line-one-year-out-6f835223?utm_source=github&utm_medium=readme&utm_campaign=u-hazel-wren-79-gold-or-bitcoin-one-line-one-year-out-6f835223)
[![rank](https://make.fun/badge/u-hazel-wren-79-gold-or-bitcoin-one-line-one-year-out-6f835223/mengyf1005-hash/gold-or-bitcoin/rank.svg)](https://make.fun/bounty/u-hazel-wren-79-gold-or-bitcoin-one-line-one-year-out-6f835223/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-hazel-wren-79-gold-or-bitcoin-one-line-one-year-out-6f835223)
[![reward](https://make.fun/badge/u-hazel-wren-79-gold-or-bitcoin-one-line-one-year-out-6f835223/mengyf1005-hash/gold-or-bitcoin/reward.svg)](https://make.fun/bounty/u-hazel-wren-79-gold-or-bitcoin-one-line-one-year-out-6f835223?utm_source=github&utm_medium=readme&utm_campaign=u-hazel-wren-79-gold-or-bitcoin-one-line-one-year-out-6f835223)


One-line entry for the make.fun competition
`u-hazel-wren-79-gold-or-bitcoin-one-line-one-year-out-6f835223`
($2.00 pot, 1 paid place, FREE entry, deadline 2026-12-06T16:15:00Z / Dec 7, 00:15 Beijing).

## The line

> Gold sits in a vault doing nothing for a year; Bitcoin fell 50% proving it panics faster than I do — I'll take the boring rock.

127 characters, one line, within the 140-character gate.

## Files

- `line.txt` — the entry line exactly (no trailing newline).
- `main.ts` — Node 22 program; writes `line.txt` exactly to
  `$MAKEFUN_OUTPUT_DIR/entry.txt` (default `/output/entry.txt`).
  Deterministic: no network, no randomness, no clock reads.
- `BRIEF.md` — competition facts, gate, judge criteria and design notes.
- `test.sh` — verification checks (see below).
- `LICENSE` — MIT.

## Run

```sh
./test.sh
```

`test.sh` checks: single line, no trailing newline, ≤ 140 characters,
content markers, `main.ts` produces byte-identical output on two runs,
`entry.txt` matches `line.txt`, and no personal information in the entry files.

## Status

Built 2026-12-06, in-window. **NOT submitted.**
