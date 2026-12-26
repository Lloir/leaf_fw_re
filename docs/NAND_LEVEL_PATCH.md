# RU watermark disable — qr.exe neutered (2026-12-26)

## What this does
Disables navissan's watermark/activation process `qr.exe` by patching its entry point to exit
immediately (`mov r0,#0; bx lr`). qr.exe is the standalone process that draws
`<<<Unlicensed version>>>` / `LIC Area:` / the qr.navissan QR. Stock has no qr.exe and works fine,
so neutering it should remove the watermark with no side effects.

## The patch (verified)
- qr.exe lives in the AUI nav image `G218ENNI.150` (MTCP+LZ4HC), at NAND 0xac0000 AND card 0x4d00000.
- Entry: module RVA 0x1e130 (ROM VA 0x8b6d1130). Original `0d c0 a0 e1 f0 58 2d e9` -> `00 00 a0 e3 1e ff 2f e1`.
- Implemented by decompressing the one MTCP chunk (seg2 chunk8), patching 8 bytes, re-LZ4HC-compressing
  (fits: 346533/346624 bytes), then fixing all word-sum checksums (chunk wordSum, seg2 drift word @+0x1c,
  SUM4@0x34) exactly like the leafsdtools_companion qy8consent patcher. .mod stays byte-size-identical.
- Verified: reconstructed ROM shows the no-op entry; seg1/seg2/SUM4 sums all reconcile.

## Files
- `nand_patched.bin` (64MB) = RU NAND with nav @0xac0000 patched + VEUP cleared. Write via leafsdtools.
- `card_patched_head.bin` (256MB) = first 256MB of the RU card with nav @0x4d00000 patched. Write to the
  card's start (raw) OR just the nav region (0x4d00000, 0x1b5b400 bytes).
- `qr_patched_final.mod` (28.6MB) = the standalone patched nav .mod (reinsert at 0xac0000 / 0x4d00000).

## NOT boot-validated
The qemu-clarion emulator hangs at the DAB radio module (tomato_RDSTMCDAB, unmodeled HW) BEFORE the UI,
so qr.exe never runs there and the watermark couldn't be reproduced/confirmed either way. The patch is
logically sound (qr.exe is the watermark app; entry->exit; checksums valid) but FINAL validation is on
the real unit. RECOVERY: re-flash stock (8252_00016328.bin) if anything is wrong.
