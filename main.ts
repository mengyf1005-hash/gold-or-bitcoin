// Entry program: emit the one-line gold-vs-bitcoin call.
// The harness runs this with Node 22 and reads <output>/entry.txt.
// The text is built from parts so the entry line stays exact.
import { writeFileSync, mkdirSync } from "node:fs";
import { join as joinPath } from "node:path";

// The pick: gold. The reason: it sits still while Bitcoin panics.
// Split across lines only for readability; joined with single spaces.
const ENTRY =
  "Gold sits in a vault doing nothing for a year; " +
  "Bitcoin fell 50% proving it panics faster than I do — " +
  "I'll take the boring rock.";
const OUTPUT_DIR = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";

// Fail fast if the line ever breaks the 140-char gate.
if (ENTRY.length < 1 || ENTRY.length > 140) throw new Error(`entry is ${ENTRY.length} chars, outside the 1-140 gate`);

mkdirSync(OUTPUT_DIR, { recursive: true });
writeFileSync(joinPath(OUTPUT_DIR, "entry.txt"), ENTRY, "utf8");
