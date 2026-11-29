# VF Macro Backport — Usage Guide (v1.6.2)

This guide describes what the pack actually does, based on a read-through of every function in `data/vf_macro/functions/`.
For the version matrix see [COMPAT.md](COMPAT.md). For install and overview see [README.md](README.md).

> Verification status: static review only. Nothing here was run in game.

## Contents

1. [Install and requirements](#1-install-and-requirements)
2. [How it works](#2-how-it-works)
3. [Storage and scoreboard reference](#3-storage-and-scoreboard-reference)
4. [Macro API](#4-macro-api)
5. [Return API](#5-return-api)
6. [`if function` simulation](#6-if-function-simulation)
7. [Data helpers](#7-data-helpers)
8. [Trigger menu (book input)](#8-trigger-menu-book-input)
9. [Configuration](#9-configuration)
10. [Known limitations](#10-known-limitations)
11. [Troubleshooting](#11-troubleshooting)
12. [Self-test](#12-self-test)
13. [Internal functions](#13-internal-functions)

---

## 1. Install and requirements

- Put the `vf-macro-backport` folder in `<world>/datapacks/`, or run `./install.sh [--dry-run] [--force] <world_dir>`.
  `install.sh` never deletes: an existing install is moved to a timestamped `.bak-*` folder.
- Run `/reload`. You should see `[VF Macro] v1.6.2 loaded` in chat.
- Command blocks must be enabled (`enable-command-block=true` on servers). The engine, `macro/*` and `if_function/*` need them. `data/*` and `return/*` do not.
- `pack.mcmeta` uses `pack_format: 10`. Newer or older game versions may show a compatibility warning. The trigger menu reads `SelectedItem.tag.pages`, so it only works on versions that still use item NBT tags (up to 1.20.4).
- On load the pack runs `forceload add 0 0` and places a command block at `0 0 0` (or `0 -64 0`, see [Configuration](#9-configuration)). **It replaces whatever block is there.**

## 2. How it works

Vanilla before 1.20.2 has no function macros. This pack runs a command string by writing it into a command block and letting the block execute it:

1. Your call stores a command string in `vf_macro:in Command`.
2. `api/macro/run` copies it to `vf_macro:engine Command` and starts `core/engine/run`.
3. One tick later the engine writes the string into the command block (`auto` off, set `Command`, `auto` on).
4. The block fires. Four ticks after that it is switched back off (`core/engine/reset`).
5. Six ticks after the call, `core/cleanup` clears the scratch storage.

Consequences:

- Everything engine-backed is **asynchronous** (about 2 ticks until the command runs).
- The engine is **one shared block**. Two engine calls in the same ~4 tick window can overwrite each other.
- The command runs as the command block, at `0 0 0`, with the block's permission level. Selectors like `@s` and relative coordinates refer to the block, not to the caller.

## 3. Storage and scoreboard reference

| Name | Purpose |
|---|---|
| `vf_macro:in` | Inputs: `Command`, `template`, `tokens`, `parts`, `replace_list`, `value`, `source`, `data`, `defaults`, `a`, `b`, `op`, `cond`, `then`, `else` |
| `vf_macro:args` | Named arguments for key lookup |
| `vf_macro:out` | Results: `Command`, `resolved`, `return_value`, `return_success`, `arith`, `ternary` |
| `vf_macro:engine` | Engine state: `Command`, `pending` |
| `vf_macro:config` | Settings: `engine_y`, `multi_exec`, `track_output` |
| `vf_macro:string`, `vf_macro:internal` | Scratch. Do not rely on them. |
| `vf_macro` (objective) | Fake players: `#vf_macro.returned`, `#vf_macro.if_success`, `#vf_macro.return_value`, `#vf_macro.arith`, `#vf_macro.arith_ok`, `#vf_macro.ternary_ok`, `#vf_macro.value`, `#vf_macro.version` (160) and scratch flags |
| `vfm_perm` (dummy) | Permission level 0–4 per player |
| `vfm_menu`, `vfm_submit`, `vfm_num` (trigger) | Menu entry points |
| `vfm_action`, `vfm_step` (dummy) | Menu state per player |

## 4. Macro API

All three entry points end in `api/macro/run`. The command runs through the engine.

### 4.1 `vf_macro:api/macro/run` — run a finished command

```mcfunction
data modify storage vf_macro:in Command set value "say Hello!"
function vf_macro:api/macro/run
```

- Errors (printed with `tellraw @a`) if `in.Command` is missing or empty.
- This is the reliable path on every supported version. Build the final string yourself.

### 4.2 `vf_macro:api/macro/parts` — resolve a list of parts

Each part is a compound: `{value:"..."}`, `{text:"..."}` or `{key:"..."}`.

- `value` wins over `text`, and `text` wins over `key`.
- `key` is looked up first in `in.replace_list` (`[{key:"k",value:"v"}]`), then in `vf_macro:args`.
- A missing key resolves to the literal `$(?)`.
- Only these `args` keys are supported in the fallback: `name`, `amount`, `player`, `msg`, `value`, `text`, `cmd`, `count`.

Working forms:

```mcfunction
# One part: its value becomes the command
data modify storage vf_macro:in parts set value [{value:"say hi"}]
function vf_macro:api/macro/parts

# One key resolved from args
data modify storage vf_macro:args cmd set value "say from args"
data modify storage vf_macro:in parts set value [{key:"cmd"}]
function vf_macro:api/macro/parts

# One key resolved from replace_list
data modify storage vf_macro:in parts set value [{key:"c"}]
data modify storage vf_macro:in replace_list set value [{key:"c",value:"say from list"}]
function vf_macro:api/macro/parts
```

Several full commands in sequence (each part is a complete command, run one by one, about 6 ticks apart):

```mcfunction
data modify storage vf_macro:config multi_exec set value 1b
data modify storage vf_macro:in parts set value [{value:"say one"},{value:"say two"},{value:"say three"}]
function vf_macro:api/macro/parts
```

Remember to set `multi_exec` back to `0b` afterwards. It is a persistent setting.

### 4.3 `vf_macro:api/macro/template` — `in.template` or `in.tokens`

```mcfunction
# Whole-string placeholder
data modify storage vf_macro:in template set value "$(cmd)"
data modify storage vf_macro:in replace_list set value [{find:"$(cmd)",value:"say Hello Steve"}]
function vf_macro:api/macro/template

# Tokens (same rules as parts)
data modify storage vf_macro:in tokens set value [{key:"cmd"}]
data modify storage vf_macro:args cmd set value "say via tokens"
function vf_macro:api/macro/template

# A template with no placeholders runs as-is
data modify storage vf_macro:in template set value "say plain"
function vf_macro:api/macro/template
```

Rules for `template` with `replace_list`: an entry matches only when `find` (or `key`) equals the **entire** template string. Otherwise a warning is printed and the template runs unchanged.

### 4.4 `vf_macro:api/macro/with_storage` — dispatcher

Merges `in.source` into `args`, then calls `template` if `in.template` is set, `parts` if `in.parts` is set, or `run` if only `in.Command` is set. No other function calls it, so it is an optional convenience.

## 5. Return API

Simulates `/return` for versions without it. It only sets flags. It does **not** stop your function. Check the flag yourself and branch.

| Function | Sets |
|---|---|
| `api/return/success` | `#vf_macro.returned = 1`, `out return_value = 1`, `out return_success = 1b` |
| `api/return/fail` | `#vf_macro.returned = 1`, `out return_value = 0`, `out return_success = 0b` |
| `api/return/value` | `returned = 1`, `out return_value` = `in.value` (or score `#vf_macro.return_value` if `in.value` is absent), `return_success = 1b` |

```mcfunction
data modify storage vf_macro:in value set value 5
function vf_macro:api/return/value
execute if score #vf_macro.returned vf_macro matches 1 run say flagged
```

Reset `#vf_macro.returned` to 0 before the next use (`macro/run`, `macro/parts`, `macro/template` and `if_function/run` do this for you).

## 6. `if function` simulation

`api/if_function/run` runs `in.Command` through the engine, then 2 ticks later `api/if_function/check` writes `#vf_macro.if_success`:

1. The command block's `SuccessCount` is read (0 means invalid command or missing function, so fail; 1 or more means success).
2. If `#vf_macro.returned` is 1, the return API wins: `return/fail` forces 0, `return/success` and `return/value` force 1.

```mcfunction
data modify storage vf_macro:in Command set value "function mypack:check"
function vf_macro:api/if_function/run
schedule function mypack:after_check 2t
```

```mcfunction
# mypack:after_check
execute if score #vf_macro.if_success vf_macro matches 1 run say ok
execute if score #vf_macro.if_success vf_macro matches 0 run say failed
```

Notes:

- `#vf_macro.if_success` is **reset (unset)** at call time and is only valid after the check. Read it in a function you `schedule` 2 ticks later.
- Give the full command including the word `function`.
- If `in.Command` is empty, it falls back to `mce:cmd Command` and `mce:api/run/cmd` when you have that other pack installed.

## 7. Data helpers

None of these use the engine. They run immediately.

### 7.1 `api/data/set` and `api/data/from_storage`

```mcfunction
data modify storage vf_macro:in data set value {name:"Steve",amount:"5"}
function vf_macro:api/data/set          # merges in.data into args

data modify storage vf_macro:in source set value {player:"Alex"}
function vf_macro:api/data/from_storage # merges in.source into args
```

They merge and do not remove the input.

### 7.2 `api/data/from_score`

Stores score `#vf_macro.value` into `args.value` as an int. `in.path` is only a signal. The target is always `args.value`.

```mcfunction
scoreboard players set #vf_macro.value vf_macro 42
function vf_macro:api/data/from_score
```

### 7.3 `api/data/defaults`

Fills missing keys of `args` (existing keys win). Consumes `in.defaults`.

```mcfunction
data modify storage vf_macro:args name set value "Steve"
data modify storage vf_macro:in defaults set value {name:"Player",amount:"1"}
function vf_macro:api/data/defaults   # name stays "Steve", amount = "1"
```

### 7.4 `api/data/arith`

Operators: `add sub mul div mod min max`. Int32 only.

```mcfunction
data modify storage vf_macro:in a set value 7
data modify storage vf_macro:in b set value 5
data modify storage vf_macro:in op set value "add"
function vf_macro:api/data/arith
# out arith = 12, score #vf_macro.arith = 12, #vf_macro.arith_ok = 1
```

- Consumes `in.a`, `in.b`, `in.op`.
- Failure (missing input, unknown op, div or mod by zero): prints an error, `#vf_macro.arith_ok = 0`, `out arith` is absent.
- A non-numeric `a` or `b` is read as 0. `mul` overflow wraps.

### 7.5 `api/data/ternary`

```mcfunction
data modify storage vf_macro:in cond set value 1b
data modify storage vf_macro:in then set value "yes"
data modify storage vf_macro:in else set value "no"
function vf_macro:api/data/ternary
# out ternary = "yes", #vf_macro.ternary_ok = 1
```

- `cond` is read with `data get`: non-zero is true, `0.5` truncates to false, non-numeric is false.
- If the chosen branch is absent, `out ternary` stays absent and `#vf_macro.ternary_ok = 0`.
- Consumes `in.cond`, `in.then`, `in.else`.

## 8. Trigger menu (book input)

Open it with `/trigger vfm_menu set 1`. The menu is a clickable front end for the API above, for players without operator rights.

### 8.1 Permission levels

`vfm_perm` is a custom scale (not real op levels). Everyone starts at 0. An admin sets it:

```mcfunction
/scoreboard players set <player> vfm_perm <0-4>
```

| Level | Menu entries unlocked |
|---|---|
| 0 | Menu `[1]`, Help `[21]` |
| 1+ | `[14]` return/success, `[15]` return/fail, `[16]` return/value, `[17]` data/set, `[22]` data/from_storage, `[23]` data/from_score, `[18]` data/arith, `[19]` data/ternary, `[20]` data/defaults |
| 3+ | `[11]` macro/template (single key), `[12]` macro/parts (several commands) |
| 4 | `[10]` macro/run (**arbitrary command**), `[13]` if_function/run |

Level 2 behaves like level 1. Give level 4 only to people you would give operator rights to.

### 8.2 Book flow

1. Click an entry (or `/trigger vfm_menu set <n>`). You receive one `writable_book`.
   **Entries that give a book first run `clear @s writable_book`, which removes all your writable books.**
2. Write the requested value(s), one per page. Close the book and keep it **in your hand**.
3. Click **[ SUBMIT ]** (or `/trigger vfm_submit set 1`).
4. The pack reads `SelectedItem.tag.pages[N]`, calls the matching API function and removes one writable book.

Numbers are collected with `/trigger vfm_num set <number>` instead of a book, because book pages are strings.

| Entry | Input |
|---|---|
| `[10]` run | page 1 = full command |
| `[11]` template | page 1 = one key name (single key only) |
| `[12]` parts | one full command per page (up to 5), run one after another |
| `[13]` if_function | page 1 = full command including `function ` |
| `[14]`/`[15]` | none |
| `[16]` return/value | page 1 = value |
| `[17]` data/set | pages 1–3 = `name`, `amount`, `value` |
| `[18]` data/arith | `vfm_num` for `a`, CONTINUE, `vfm_num` for `b`, CONTINUE, page 1 = op |
| `[19]` data/ternary | `vfm_num` for `cond`, CONTINUE, pages 1–2 = `then`, `else` |
| `[20]` data/defaults | pages 1–2 = default `name`, `amount` |
| `[22]` data/from_storage | pages 1–3 = `name`, `amount`, `value` |
| `[23]` data/from_score | `vfm_num` = number, then SUBMIT |

Example, run a command through the menu (level 4):

1. `/trigger vfm_menu set 10`
2. Write `say hello` on page 1, close the book with it in hand.
3. Click **[ SUBMIT ]**.

Example, `macro/template` (level 3): put the command in `args` yourself first, then write the key on page 1.

```mcfunction
/data modify storage vf_macro:args cmd set value "say from template"
```

### 8.3 Menu caveats

See [Known limitations](#10-known-limitations): entries `[17]`, `[20]` and `[22]` do not currently change `args`, and `[13]` does not report its result.

## 9. Configuration

Stored in `vf_macro:config` and created by `core/load` if missing.

| Key | Default | Meaning |
|---|---|---|
| `engine_y` | `0` | `0` uses the block at `0 0 0`. `-64` uses `0 -64 0` (1.18+ worlds). |
| `multi_exec` | `0b` | `1b` runs a `parts` or `tokens` list as sequential full commands. |
| `track_output` | `0b` | Reserved. |

```mcfunction
data modify storage vf_macro:config engine_y set value -64
```

Set `engine_y` before first use, then `/reload` so the block is placed at the new position.

## 10. Known limitations

1. **No general `$(key)` substitution.** Text and key fragments are not concatenated. With two or more resolved fragments and `multi_exec` off, `force_join` prints `ERROR: multiple segments resolved`. Build the final string yourself and use `macro/run`.
2. **The README `say Hello $(name), you received $(amount) diamonds!` example is special-cased.** In `api/macro/template` it only fires when `args.name` is exactly `"Steve"` and `args.amount` is exactly `"5"`, and then runs the hardcoded string `say Hello Steve, you received 5 diamonds!`. Any other values do not substitute.
3. **Single shared engine.** Concurrent engine calls can race (about 4 ticks).
4. **Menu `[17]` data/set, `[20]` data/defaults, `[22]` data/from_storage do not update `args`.** The menu writes `in.name`, `in.amount`, `in.value`, but the APIs read `in.data`, `in.defaults` and `in.source`. Menu `[17]` and `[22]` print `args updated` anyway. Menu `[20]` prints an `in.defaults not set` error. Set `args` with `/data modify` until this is fixed. `[11]` therefore needs `args` filled by hand.
5. **Menu `[13]` if_function** does not report the result to the player (`vfm_waiting_if` and `trigger/finish/if_function_report` are never wired up). Read `#vf_macro.if_success` yourself after 2 ticks.
6. **`clear @s writable_book`** on menu start removes all of the player's writable books.
7. **Engine block position.** The load function overwrites the block at `0 0 0` and force-loads chunk `0 0`.
8. **`macro/run` is arbitrary command execution.** Whoever can call it (level 4, or any function that sets `in.Command`) can run any command as the command block.
9. `data/arith`, `data/ternary`, `data/defaults` are marked UNVERIFIED in game in COMPAT.md.
10. The `string/*` helpers `resolve` only knows the keys `name amount player value msg text count target`.

## 11. Troubleshooting

| Symptom | Likely cause |
|---|---|
| Nothing happens after `macro/run` | `enable-command-block=false`, chunk `0 0` not loaded, or another engine call overwrote the command within 4 ticks |
| `ERROR: vf_macro:in Command is not set` | Set `in.Command` before calling |
| `ERROR: multiple segments resolved` | You passed 2+ fragments without `multi_exec`. See limitation 1. |
| `$(?)` appears in output | The key is not in `replace_list` or `args` (or not in the supported key list) |
| `Permission level too low` | `vfm_perm` is below the required level. See section 8.1. |
| `No written book in your hand` | Close the book and keep it selected in your hotbar before clicking SUBMIT |
| Menu says nothing after `/trigger` | Triggers need to be enabled. They are re-enabled every tick, so check that the pack is loaded (`/reload`). |
| `if_success` always 0 | Read it before the 2 tick check ran, or the target function is missing |

## 12. Self-test

Run this on a local test world after installing, with no book or menu involved:

```mcfunction
/function vf_macro:test/run
```

After about 3 seconds chat shows one line per entry point:

```
[VF Macro Test] macro/run: PASS
[VF Macro Test] macro/parts: PASS
[VF Macro Test] macro/template: PASS
```

Each test runs a command that sets one scoreboard value to 1 and checks it. It needs command blocks enabled. It removes `vf_macro:args cmd` when done. Any FAIL line means that entry point is not working in your setup. If nothing prints at all, the pack did not load (check `/datapack list` and the game log).

## 13. Internal functions

Do not call these directly. They are `core/*`, `string/*` (except as listed above) and `trigger/start/*`, `trigger/finish/*`, `trigger/route`, `trigger/tick`, `trigger/setup`, `trigger/on_join`, `trigger/submit_router`.

Defined but not called by anything in the pack (legacy or helpers): `string/clear`, `string/join`, `string/replace`, `string/set`, `string/build_extra`, `string/sign_write`, `string/sign_read`, `core/macro/substitute`, `core/macro/expand_tokens`, `core/macro/collect_keys`, `core/macro/resolve_key`, `core/macro/replace_list_to_parts`, `core/macro/replace_one`, `core/macro/tellraw_resolved`, `trigger/finish/if_function_report`.
