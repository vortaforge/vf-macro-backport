# VF Macro Backport

**VortaForge-compatible macro system for Minecraft 1.16–1.20**

Brings a command execution engine, `/return` simulation, `execute if function` simulation, small data helpers and a permission-gated `/trigger` menu to versions without native function macros. No external plugins or string libraries required.

> **Version support (v1.6.2)**
> The engine, return, `if_function` and data APIs work on 1.16–1.20.1. Macro substitution is limited: build the final command string and run it with `api/macro/run`. See [COMPAT.md](COMPAT.md) for the full matrix and known bugs.

## Documentation

**Full usage guide: [USAGE.md](USAGE.md)**

It covers the macro, return, `if_function` and data APIs, the trigger menu and its permission levels, configuration, known limitations and troubleshooting.

Other files:

- [COMPAT.md](COMPAT.md) — compatibility matrix and known bugs
- [CREDITS.md](CREDITS.md) — AI disclosure
- [LICENSE](LICENSE)

## Installation

1. Drop the `vf-macro-backport` folder into your world's `datapacks/` directory, or run `./install.sh [--dry-run] [--force] <world_dir>`.
2. Run `/reload` in the game.

Command blocks must be enabled for the engine-backed APIs. See [USAGE.md](USAGE.md#1-install-and-requirements).

## Quick start

```mcfunction
data modify storage vf_macro:in Command set value "say Hello!"
function vf_macro:api/macro/run
```

Check that it works on your world: `/function vf_macro:test/run` (prints PASS/FAIL per entry point).

Everything else is in [USAGE.md](USAGE.md).

## License

Unlicense — Public Domain.
