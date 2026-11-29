#!/usr/bin/env bash
# AI ile yazıldı (Claude, Anthropic)
#
# VF Macro Backport - local installer
#
# Copies this datapack into <world>/datapacks/vf-macro-backport.
# - Never deletes anything: an existing install is MOVED to a timestamped .bak-* folder.
# - Only touches the target world's datapacks/ folder. No network, no tokens, no server control.
# - Does not start or test anything. After installing, run /reload yourself on a LOCAL world.
#
# Usage:
#   ./install.sh [--dry-run] [--force] <world_dir>
#
#   <world_dir>  folder that contains level.dat (e.g. ~/.minecraft/saves/MyWorld)
#   --dry-run    print what would happen, change nothing
#   --force      skip the level.dat check (use only if you know the path is right)

set -euo pipefail

PACK_NAME="vf-macro-backport"
DRY=0
FORCE=0
WORLD=""

die()  { printf 'ERROR: %s\n' "$*" >&2; exit 1; }
info() { printf '%s\n' "$*"; }
run()  { if [ "$DRY" -eq 1 ]; then printf '[dry-run] %s\n' "$*"; else "$@"; fi; }

while [ $# -gt 0 ]; do
  case "$1" in
    --dry-run) DRY=1 ;;
    --force)   FORCE=1 ;;
    -h|--help) sed -n '2,17p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    -*)        die "unknown option: $1" ;;
    *)         [ -z "$WORLD" ] || die "only one world_dir allowed"; WORLD="$1" ;;
  esac
  shift
done

[ -n "$WORLD" ] || die "missing <world_dir>. Try: $0 --help"

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# --- source sanity ---------------------------------------------------------
[ -f "$SRC/pack.mcmeta" ] || die "pack.mcmeta not found next to install.sh ($SRC)"
[ -d "$SRC/data/vf_macro/functions" ] || die "data/vf_macro/functions not found ($SRC)"

# --- target sanity ---------------------------------------------------------
[ -d "$WORLD" ] || die "world_dir does not exist: $WORLD"
WORLD="$(cd "$WORLD" && pwd)"
if [ "$FORCE" -ne 1 ] && [ ! -f "$WORLD/level.dat" ]; then
  die "no level.dat in $WORLD - not a world folder (use --force to override)"
fi

# Refuse to install into the source folder itself
case "$WORLD/" in "$SRC"/*) die "world_dir must not be inside the pack folder" ;; esac

DEST_ROOT="$WORLD/datapacks"
DEST="$DEST_ROOT/$PACK_NAME"

# --- warnings (informational only) ------------------------------------------
PROPS="$WORLD/../server.properties"
if [ -f "$PROPS" ] && grep -qiE '^enable-command-block=false' "$PROPS"; then
  info "WARNING: server.properties has enable-command-block=false."
  info "         The command-block engine (api/macro/run, if_function, multi_exec) will not work."
  info "         api/data/defaults, arith and ternary do not need it."
fi
info "NOTE: pack_format in pack.mcmeta is 10; other game versions may show a compatibility warning."

# --- install ----------------------------------------------------------------
run mkdir -p "$DEST_ROOT"

if [ -e "$DEST" ]; then
  BAK="$DEST.bak-$(date +%Y%m%d-%H%M%S)"
  info "Existing install found -> moving to: $BAK"
  run mv "$DEST" "$BAK"
fi

run mkdir -p "$DEST"
run cp "$SRC/pack.mcmeta" "$DEST/"
run cp -R "$SRC/data" "$DEST/"
for f in README.md USAGE.md COMPAT.md CREDITS.md LICENSE; do
  [ -f "$SRC/$f" ] && run cp "$SRC/$f" "$DEST/"
done

if [ "$DRY" -eq 1 ]; then
  info "Dry run finished. Nothing was changed."
else
  # verify the copy
  [ -f "$DEST/pack.mcmeta" ] || die "verify failed: pack.mcmeta missing in $DEST"
  CNT_SRC=$(find "$SRC/data" -type f | wc -l)
  CNT_DST=$(find "$DEST/data" -type f | wc -l)
  [ "$CNT_SRC" -eq "$CNT_DST" ] || die "verify failed: file count $CNT_SRC != $CNT_DST"
  info "Installed $CNT_DST data files to: $DEST"
  info "Next: open the world locally and run /reload  (do not test on a public server)."
fi
