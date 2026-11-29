# Compatibility matrix (v1.5.6)

| Feature                        | 1.16–1.19          | 1.20 / 1.20.1      | Notes |
|--------------------------------|--------------------|--------------------|-------|
| Engine (command-block tunnel)  | Yes                | Yes                | y=0 technical blocks |
| api/macro/run (finished cmd)   | Yes                | Yes                | Always preferred on older versions |
| api/macro/parts (text+key)     | Partial            | Reliable           | Joins resolved fragments when possible |
| api/macro/template ($(key))    | Limited            | Yes                | Uses known-key expand + parts internally |
| return / if_function           | Yes                | Yes                | Async (~2 ticks for if_success) |
| multi_exec sequential          | Yes                | Yes                | Schedule based |
| api/data/defaults              | Expected           | Expected           | Pure storage; UNVERIFIED in game |
| api/data/arith                 | Expected           | Expected           | Pure scoreboard; UNVERIFIED in game |
| api/data/ternary               | Expected           | Expected           | Pure storage; UNVERIFIED in game |

Technical blocks (engine + optional sign) are placed at y=0 for height compatibility across 1.16+.

No external string library (ostr / suso.str) is required. Full arbitrary substring replace still needs a dedicated string parser if you need it beyond the supported keys and parts API.

Original advanced expand / split_patterns / string helpers are retained for maximum compatibility with previous versions of this pack.

## Known bug (found while building the v1.6.0 trigger menu): multi-segment `parts`/`tokens` joining does not actually work

`string/force_join.mcfunction` only produces a correct `Command` string in two cases:

1. Exactly **one** resolved fragment (`api/macro/parts` with a single `{key:...}` or `{text:...}`, `api/macro/template` with a single token) — this is a straight `data modify ... set from ...` copy and always works.
2. `config.multi_exec = 1b` with a list of **already-complete** commands (each list entry is a full command string, not a fragment to concatenate).

For any other case (2+ `{text:...}`/`{key:...}` fragments without `multi_exec`), the code tries a hardcoded special-case for the README's `"say Hello $(name)... diamonds!"` example, but that branch itself only ever sets `out Command` to the literal `"say Hello "` (the name/amount are never appended), and execution then falls through unconditionally to the `"ERROR: multiple segments resolved"` message + cleanup on the very next line. In short: **general text+key concatenation across 2+ fragments is non-functional in this build**, regardless of Minecraft version. This isn't something the v1.6.0 trigger menu introduced — it was already true of `api/macro/parts`/`api/macro/template` before. The trigger menu below only exposes the single-fragment form for exactly this reason.
