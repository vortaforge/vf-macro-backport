# CREDITS / AI disclosure

The following change was made with AI assistance (Claude, Anthropic):

- 2026-11-28: Removed the `return` command (Java 1.20+ only) from
  `data/vf_macro/functions/api/macro/template.mcfunction` and
  `data/vf_macro/functions/string/force_join.mcfunction`. Early exit is now
  emulated with the `#vf_macro.skip` / `#vf_macro.force_ok` scoreboard flags so
  both functions parse on 1.16-1.19 (tested log: 1.18.2).
- 2026-11-29: Written with AI (Claude, Anthropic). Added three new API functions:
  `data/vf_macro/functions/api/data/defaults.mcfunction`,
  `.../api/data/arith.mcfunction`, `.../api/data/ternary.mcfunction`.
  Also touched: `core/load.mcfunction` (scratch score init), `README.md`, `COMPAT.md`.
  Verification: static only (JSON parse, reference check, line lint). NOT run in game.
- 2026-11-29: Written with AI (Claude, Anthropic). Added `USAGE.md` (usage guide
  based on a static read of all functions) and replaced the usage sections of
  `README.md` with a link to it. `install.sh` now also copies `USAGE.md`.
  Verification: static only. NOT run in game.
- 2026-11-29: Written with AI (Claude, Anthropic). Fixed `core/load.mcfunction`
  (removed `data remove storage vf_macro:args`, an invalid command without a path
  that made the whole load function fail to parse). Fixed
  `core/macro/resolve_tokens.mcfunction` so `api/macro/template` with `tokens`
  also looks keys up in `vf_macro:args` (it resolved to `$(?)` before). Added
  `test/run`, `test/step_parts`, `test/step_template`, `test/report`.
  Verification: mecha 0.101.0 syntax check passed for 1.16, 1.18, 1.19, 1.20.
  NOT run in game.
- 2026-11-29: Written with AI (Claude, Anthropic). Menu entry [12] (macro/parts)
  now sends one full command per book page (up to 5) through `api/macro/parts`
  with `multi_exec`, instead of a single key. Files: `trigger/finish/parts`,
  `trigger/start/parts`, `trigger/menu`. Verification: mecha syntax check only.
  NOT run in game.
