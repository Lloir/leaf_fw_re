#!/usr/bin/env bash
# leaf-cws-diff.sh — find the persisted "Share data with Nissan / CarwingsAgreed"
# byte on a Nissan Leaf QY8252NF head unit by diffing two SD/config captures.
#
# WHY: the boot "Share data with Nissan" consent screen (HMI screen `AgreeTelematics`,
# property `CarwingsAgreed`) is driven by the NAND `ObjSubstance.skn` EB-GUIDE model,
# which references the gate by hash (not a flat pointer) — so it can't be grepped and
# flipped offline. The reversible, no-reflash route is to let the car tell us which
# byte changes when you toggle the data-sharing setting, then lock that byte on the SD.
#
# WORKFLOW (on the car):
#   1. With "Share data with Nissan" OFF (default/nagging state), use LeafSDTools to:
#        - back up the Configuration Area  -> conf_*.txt
#        - copy  <SD>/PRIVATE/CWS/AP/CWS_CNF  and  <SD>/PRIVATE/CWS/AP/CWS_SYS
#      Put all of them in a folder, e.g.  ./before/
#   2. In the car menu, TOGGLE the data-sharing / telematics-consent setting (agree).
#      Re-dump the same files into  ./after/
#   3. Run:  leaf-cws-diff.sh ./before ./after
#
# The script byte-diffs the small CWS records and item-diffs the conf text, and prints
# exactly which byte(s) changed — that is your candidate consent flag. Then set that
# byte on the SD (keeping a backup; see leaf-sd-flash.sh), reboot, and confirm the nag
# is gone. Fully reversible: restore the original SD/file to undo.
#
# This tool only READS the two capture folders and writes a report to stdout. It never
# touches the car or the SD.

set -euo pipefail

die(){ echo "error: $*" >&2; exit 1; }

[ $# -eq 2 ] || die "usage: $0 <before-dir> <after-dir>"
BEFORE=$1; AFTER=$2
[ -d "$BEFORE" ] || die "not a directory: $BEFORE"
[ -d "$AFTER"  ] || die "not a directory: $AFTER"

command -v cmp  >/dev/null || die "need 'cmp' (coreutils)"
command -v xxd  >/dev/null || die "need 'xxd'"

hr(){ printf '%s\n' "----------------------------------------------------------------------"; }

# --- byte-level diff of a binary record, printing changed offsets --------------
diff_bin(){
  local name=$1 a="$BEFORE/$1" b="$AFTER/$1"
  if [ ! -f "$a" ] || [ ! -f "$b" ]; then
    printf '  %-16s : missing in one capture (before:%s after:%s) — skipped\n' \
      "$name" "$([ -f "$a" ] && echo y || echo n)" "$([ -f "$b" ] && echo y || echo n)"
    return
  fi
  local sa sb; sa=$(stat -c%s "$a"); sb=$(stat -c%s "$b")
  printf '  %-16s : before=%sB after=%sB\n' "$name" "$sa" "$sb"
  if cmp -s "$a" "$b"; then
    printf '      -> IDENTICAL (no change from this toggle)\n'
    return
  fi
  if [ "$sa" != "$sb" ]; then
    printf '      -> SIZE CHANGED (%s -> %s)\n' "$sa" "$sb"
  fi
  printf '      -> CHANGED bytes (offset: before -> after):\n'
  # cmp -l gives 1-based offsets in octal; normalise to hex offset + hex values.
  cmp -l "$a" "$b" 2>/dev/null | while read -r off ov nv; do
    local o=$(( off - 1 ))
    printf '         @0x%04x (%4d):  %02x -> %02x\n' "$o" "$o" "$((8#$ov))" "$((8#$nv))"
  done
  printf '      before:\n'; xxd "$a" | sed 's/^/         /'
  printf '      after :\n'; xxd "$b" | sed 's/^/         /'
}

# --- item-level diff of a LeafSDTools conf_*.txt -------------------------------
diff_conf(){
  local a b
  a=$(ls "$BEFORE"/conf_*.txt 2>/dev/null | head -1 || true)
  b=$(ls "$AFTER"/conf_*.txt  2>/dev/null | head -1 || true)
  if [ -z "$a" ] || [ -z "$b" ]; then
    printf '  conf_*.txt       : not present in both captures — skipped\n'
    return
  fi
  printf '  conf_*.txt       : %s  vs  %s\n' "$(basename "$a")" "$(basename "$b")"
  # conf lines look like: "<ID> <LEN> <HEXVALUE>" after a small header.
  if diff <(grep -E '^[0-9A-Fa-f]{2} ' "$a") <(grep -E '^[0-9A-Fa-f]{2} ' "$b") >/dev/null; then
    printf '      -> IDENTICAL item set\n'
    return
  fi
  printf '      -> CHANGED config items (< before / > after):\n'
  diff <(grep -E '^[0-9A-Fa-f]{2} ' "$a") <(grep -E '^[0-9A-Fa-f]{2} ' "$b") \
    | grep -E '^[<>]' | sed 's/^/         /'
}

echo "Leaf CarWings consent-byte diff"
echo "before: $BEFORE"
echo "after : $AFTER"
hr
echo "Binary CWS records:"
diff_bin "CWS_CNF"
diff_bin "CWS_SYS"
diff_bin "CWS_COM"
hr
echo "Configuration Area:"
diff_conf
hr
cat <<'NOTE'
Interpretation:
  * A single stable byte that flips (e.g. 00<->01) in CWS_CNF or one conf item is your
    CarwingsAgreed / consent flag. Set it to the "agreed" value on the SD to kill the nag.
  * CWS_CNF ends in a 2-byte checksum (observed 77 85). If you edit CWS_CNF you must fix
    that checksum or the unit may reject/rewrite the file — capture a few toggles to learn it.
  * If NOTHING changes across the toggle, the consent is not persisted (truly unconditional
    boot nag) -> the only fix is the NAND ObjSubstance.skn / Telema-CC route (see runbook §11,
    route 2); deploy that with leaf-sd-flash.sh after reflash.
  * Always keep the untouched original SD as your rollback.
NOTE
