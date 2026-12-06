// Gold or Bitcoin: One Line, One Year Out — u-hazel-wren-79-gold-or-bitcoin-one-line-one-year-out-6f835223
// This program writes the entry line, exactly, to <output>/entry.txt.
// No trailing newline: the file holds the line and nothing else, so its
// character count is the line's character count (127).
import { mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";

const LINE =
  "Gold sits in a vault doing nothing for a year; Bitcoin fell 50% proving it panics faster than I do — I'll take the boring rock.";

const outDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
mkdirSync(outDir, { recursive: true });
writeFileSync(join(outDir, "entry.txt"), LINE, "utf8");
