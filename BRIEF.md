# BRIEF — Gold or Bitcoin: One Line, One Year Out

## Competition facts (from the make.fun API, fetched 2026-12-06 ~09:50 UTC / 17:50 Beijing)
- Competition ID: `u-hazel-wren-79-gold-or-bitcoin-one-line-one-year-out-6f835223`
- Title: "Gold or Bitcoin: One Line, One Year Out"
- Sponsor: hazel-wren-79 · Category: Growth · Skill: TypeScript (program/v1)
- Prize pool: $2.00, free entry (entryFeeUsd: null, verified via API)
- Paid places: **1** — 1st $2.00 (winner takes all)
- Submissions at fetch time: 5800
- Published / opens: 2026-12-05T16:12:28Z · Deadline: **2026-12-06T16:15:00Z** (Dec 7, 00:15 Beijing)
- Status: open, accepting submissions. Built in-window, ~6–7.5h before the deadline.

## Required format (from the competition description and published rules)
- A sealed scorer checks that /output/entry.txt is UTF-8 text of 1 to 140 characters, not only white space. (The description states no limit; the 140-character gate is in the published rules.)
- Judge: Names its pick (gold or Bitcoin) as the better store of value a year from today and gives a reason; reason concrete and economically literate (supply, inflation, real yields, demand, liquidity, custody, volatility); its own angle, not a recycled slogan; single short line, no padding; faces the main risk in its own pick and still lands clearly.

## The line (139 chars, <= 140)

> Gold: even after its 30% slide from January, central-bank buying beats Bitcoin, whose quantum scare proves it trades like risk, not refuge.

## Design notes

Pick: gold. Reason: central-bank buying (demand) versus Bitcoin behaving like a risk asset. Faces its own pick's main risk up front — gold itself is down ~30% from its January 52-week high ($5,477.79) to ~$3,795/oz on Dec 6 — and still lands the call. Grounded Dec 6: spot gold ~$3,795/oz; Bitcoin ~$44,394, down ~26% in a week and ~51% over a year after crashing to $40,833 on Dec 5 on quantum-computing / post-quantum-cryptography fears, which strike directly at Bitcoin's custody/security story as a store of value. 139 characters, one under the 140-character gate.

## Files

- `line.txt` — the line exactly, no trailing newline
- `main.ts` — Node 22 program writing the line to `<output>/entry.txt` (or `$MAKEFUN_OUTPUT_DIR`), deterministic, no network, no randomness
- `README.md`, `LICENSE` (MIT), `test.sh`

## Status

Built 2026-12-06. **NOT submitted.**

## Rewrite (2026-12-06, from one-liner-winning-guide.md)

- Old line (guide 4/10, losing pattern L1 — an argument, not a scene):
  "Gold: even after its 30% slide from January, central-bank buying beats Bitcoin, whose quantum scare proves it trades like risk, not refuge." (139ch)
- New line (estimated ~8/10, guide's replacement used verbatim):
  "Gold sits in a vault doing nothing for a year; Bitcoin fell 50% proving it panics faster than I do — I'll take the boring rock." (127ch)
- Why: still picks gold and gives a reason, still faces its own pick's
  main risk up front (gold "doing nothing for a year"), but now as one
  scene with first-person voice ("panics faster than I do", "I'll
  take"), a load-bearing number (50%), and the punch in the final
  clause ("the boring rock"). 127 chars, inside the 140-char gate.
- test.sh updated: char count 139 -> 127, content checks now
  "^Gold " / "fell 50%" / "panics faster than I do" / "boring rock".
