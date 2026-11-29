# CREDITS / AI disclosure

The following change was made with AI assistance (Claude, Anthropic):

- 2026-11-28: Removed the `return` command (Java 1.20+ only) from
  `data/vf_macro/functions/api/macro/template.mcfunction` and
  `data/vf_macro/functions/string/force_join.mcfunction`. Early exit is now
  emulated with the `#vf_macro.skip` / `#vf_macro.force_ok` scoreboard flags so
  both functions parse on 1.16-1.19 (tested log: 1.18.2).
- 2026-11-29: AI ile yazıldı (Claude, Anthropic). Added three new API functions:
  `data/vf_macro/functions/api/data/defaults.mcfunction`,
  `.../api/data/arith.mcfunction`, `.../api/data/ternary.mcfunction`.
  Also touched: `core/load.mcfunction` (scratch score init), `README.md`, `COMPAT.md`.
  Verification: static only (JSON parse, reference check, line lint). NOT run in game.
