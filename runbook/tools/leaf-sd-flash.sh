#!/usr/bin/env bash
#
# leaf-sd-flash.sh — safely write a Nissan Leaf QY8 head-unit SD backup to an SD card.
#
# Two modes:
#   1. IMAGE restore : flash a backed-up image file (.img / .bin) onto an SD card.
#   2. CLONE         : copy one SD card (the original) byte-for-byte onto another SD card.
#
# Designed to be hard to misuse: it refuses non-removable / mounted / system disks,
# shows you exactly what it will erase, makes you type the target device to confirm,
# and verifies the write with a SHA-256 read-back afterwards.
#
# SPDX-License-Identifier: MIT
#
# Usage:
#   sudo ./leaf-sd-flash.sh --image  <file.img|.bin>   --target /dev/sdX
#   sudo ./leaf-sd-flash.sh --clone  --source /dev/sdY --target /dev/sdX
#
# Options:
#   --image  FILE     Source image file to flash (.img or .bin, raw).
#   --clone           Clone mode: source is a block device, not a file.
#   --source DEV      Source block device (clone mode only).
#   --target DEV      Destination SD card block device (WILL BE ERASED).
#   --bs SIZE         Block size for dd (default 4M).
#   --no-verify       Skip the post-write SHA-256 read-back check (not recommended).
#   --assume-yes      Skip the interactive prompts. REQUIRES --i-understand.
#   --i-understand    Acknowledge that --target will be irreversibly overwritten.
#   -h | --help       Show this help.
#
set -euo pipefail

PROG=$(basename "$0")
BS=4M
MODE=""           # image | clone
SRC_IMAGE=""
SRC_DEV=""
TGT=""
VERIFY=1
ASSUME_YES=0
I_UNDERSTAND=0

die(){ echo "ERROR: $*" >&2; exit 1; }
info(){ echo ">> $*"; }

usage(){ sed -n '2,40p' "$0" | sed 's/^# \{0,1\}//'; exit "${1:-0}"; }

# ---- parse args ----
while [ $# -gt 0 ]; do
  case "$1" in
    --image)      MODE=image; SRC_IMAGE="${2:-}"; shift 2;;
    --clone)      MODE=clone; shift;;
    --source)     SRC_DEV="${2:-}"; shift 2;;
    --target)     TGT="${2:-}"; shift 2;;
    --bs)         BS="${2:-}"; shift 2;;
    --no-verify)  VERIFY=0; shift;;
    --assume-yes) ASSUME_YES=1; shift;;
    --i-understand) I_UNDERSTAND=1; shift;;
    -h|--help)    usage 0;;
    *) die "unknown option: $1 (see --help)";;
  esac
done

# ---- preconditions ----
[ "$(id -u)" -eq 0 ] || die "must run as root (writing raw to a block device). Re-run with sudo."
for t in lsblk dd sha256sum blockdev; do command -v "$t" >/dev/null || die "missing required tool: $t"; done
[ -n "$MODE" ] || { echo "No mode given."; usage 1; }
[ -n "$TGT" ]  || die "--target is required."
[ -b "$TGT" ]  || die "--target '$TGT' is not a block device."

if [ "$MODE" = image ]; then
  [ -n "$SRC_IMAGE" ] || die "--image FILE is required in image mode."
  [ -f "$SRC_IMAGE" ] || die "image file not found: $SRC_IMAGE"
  [ -r "$SRC_IMAGE" ] || die "image file not readable: $SRC_IMAGE"
  SRC_DESC="image file: $SRC_IMAGE"
  SRC_SIZE=$(stat -c %s "$SRC_IMAGE")
  READ_FROM="$SRC_IMAGE"
else
  [ -n "$SRC_DEV" ] || die "--source DEV is required in clone mode."
  [ -b "$SRC_DEV" ] || die "--source '$SRC_DEV' is not a block device."
  [ "$SRC_DEV" != "$TGT" ] || die "source and target are the same device."
  SRC_DESC="source device: $SRC_DEV"
  SRC_SIZE=$(blockdev --getsize64 "$SRC_DEV")
  READ_FROM="$SRC_DEV"
fi

# ---- normalise target to its whole-disk node (reject partitions like /dev/sdX1) ----
TGT_NAME=$(basename "$TGT")
PKNAME=$(lsblk -ndo PKNAME "$TGT" 2>/dev/null || true)
[ -z "$PKNAME" ] || die "--target '$TGT' is a partition of /dev/$PKNAME. Pass the whole disk (/dev/$PKNAME)."

# ---- safety checks on the target ----
RM=$(lsblk -ndo RM "$TGT" | tr -d ' ')          # 1 = removable
RO=$(lsblk -ndo RO "$TGT" | tr -d ' ')          # 1 = read-only
TGT_SIZE=$(blockdev --getsize64 "$TGT")
MODEL=$(lsblk -ndo MODEL "$TGT" | sed 's/ *$//')
TRAN=$(lsblk -ndo TRAN "$TGT" | tr -d ' ')

[ "$RO" = "1" ] && die "target $TGT is read-only (check the SD card's lock switch)."

# refuse the disk that holds the running root filesystem
ROOTSRC=$(findmnt -no SOURCE / 2>/dev/null || true)
if [ -n "$ROOTSRC" ]; then
  ROOTDISK=$(lsblk -ndo PKNAME "$ROOTSRC" 2>/dev/null || basename "$ROOTSRC")
  [ "/dev/$ROOTDISK" = "$TGT" ] && die "refusing: $TGT is the system/root disk."
fi

# warn hard if the target is not removable (could be an internal/USB hard drive)
NONREMOVABLE_OK=0
if [ "$RM" != "1" ]; then
  echo "!! WARNING: $TGT is NOT flagged removable (RM=0). This may be an internal disk,"
  echo "!!          an SSD, or a USB hard drive — NOT an SD card. Double-check before continuing."
  NONREMOVABLE_OK=1
fi

# size sanity
[ "$SRC_SIZE" -le "$TGT_SIZE" ] || die "source ($SRC_SIZE bytes) is larger than target $TGT ($TGT_SIZE bytes)."

# ---- show plan ----
echo
echo "============================= FLASH PLAN ============================="
echo "  $SRC_DESC"
printf "  source size : %'d bytes (%s)\n" "$SRC_SIZE" "$(numfmt --to=iec "$SRC_SIZE" 2>/dev/null || echo "$SRC_SIZE")"
echo "  TARGET      : $TGT   model='${MODEL:-?}' tran='${TRAN:-?}' removable=$RM"
printf "  target size : %'d bytes (%s)\n" "$TGT_SIZE" "$(numfmt --to=iec "$TGT_SIZE" 2>/dev/null || echo "$TGT_SIZE")"
echo "  block size  : $BS"
echo "  verify      : $([ "$VERIFY" = 1 ] && echo 'yes (sha256 read-back)' || echo 'NO')"
echo "---------------------------------------------------------------------"
echo "  Current partitions on the target (all of this will be DESTROYED):"
lsblk -o NAME,SIZE,FSTYPE,LABEL,MOUNTPOINT "$TGT" | sed 's/^/    /'
echo "====================================================================="
echo

# ---- unmount anything mounted on the target ----
MOUNTED=$(lsblk -nro MOUNTPOINT "$TGT" | grep -v '^$' || true)
if [ -n "$MOUNTED" ]; then
  echo "The following target partitions are mounted and must be unmounted:"
  echo "$MOUNTED" | sed 's/^/    /'
  if [ "$ASSUME_YES" != 1 ]; then
    read -r -p "Unmount them now? [y/N] " a; [ "${a:-}" = y ] || [ "${a:-}" = Y ] || die "aborted (target still mounted)."
  fi
  while read -r mp; do [ -n "$mp" ] && umount "$mp"; done <<< "$MOUNTED"
  info "unmounted."
fi

# ---- confirmation ----
if [ "$ASSUME_YES" = 1 ]; then
  [ "$I_UNDERSTAND" = 1 ] || die "--assume-yes requires --i-understand (safety)."
  [ "$NONREMOVABLE_OK" = 0 ] || die "refusing --assume-yes on a non-removable target. Confirm interactively."
  info "--assume-yes: proceeding without prompts."
else
  echo "This will PERMANENTLY ERASE everything on $TGT."
  read -r -p "Type the target device path exactly ('$TGT') to confirm: " typed
  [ "$typed" = "$TGT" ] || die "confirmation did not match ('$typed' != '$TGT'). Aborted."
fi

# ---- write ----
info "writing $READ_FROM -> $TGT ..."
if command -v pv >/dev/null 2>&1; then
  pv -s "$SRC_SIZE" "$READ_FROM" | dd of="$TGT" bs="$BS" iflag=fullblock oflag=direct conv=fsync 2>/dev/null
else
  dd if="$READ_FROM" of="$TGT" bs="$BS" iflag=fullblock oflag=direct conv=fsync status=progress
fi
sync
info "write complete, flushing..."
blockdev --flushbufs "$TGT" 2>/dev/null || true

# ---- verify (read back SRC_SIZE bytes from target, compare sha256) ----
if [ "$VERIFY" = 1 ]; then
  info "verifying (sha256 of $SRC_SIZE bytes)..."
  SRC_HASH=$(dd if="$READ_FROM" bs="$BS" count=$(( (SRC_SIZE + 1048575) / 1048576 )) iflag=fullblock 2>/dev/null \
             | head -c "$SRC_SIZE" | sha256sum | awk '{print $1}')
  TGT_HASH=$(dd if="$TGT" bs="$BS" iflag=fullblock 2>/dev/null \
             | head -c "$SRC_SIZE" | sha256sum | awk '{print $1}')
  echo "    source sha256: $SRC_HASH"
  echo "    target sha256: $TGT_HASH"
  if [ "$SRC_HASH" = "$TGT_HASH" ]; then
    info "VERIFY OK — target matches source."
  else
    die "VERIFY FAILED — target does NOT match source. Do NOT use this card; re-flash."
  fi
fi

sync
info "done. You can now remove $TGT."
