# TASK: reverse + reproduce the UPDATE-payload 64-bit block cipher (Clarion QY8252NF, my own car — interoperability/repair). Fully local, offline, static analysis only.

## What's established (do not redo)
Firmware UPDATE payloads are ECB-encrypted with a 64-bit block cipher that has a fixed embedded key.
Known-plaintext pair (ciphertext ↔ plaintext of the SAME original NAND):
- CIPHERTEXT: `UPDATE.BAK` (encrypted original backup, 61.5 MB)
- PLAINTEXT : `8252_00016328.bin` (that same NAND decrypted, 64 MB)
- TARGET    : `UPDATE.DAT` (modified payload). 99.1% already recovered by known-plaintext codebook into
  `UPDATE.DAT.dec`; the remaining ~10,040 blocks (one contiguous region, byte 0x7fb000–0x81f940) are
  genuinely-new plaintext not present in the original, so ONLY the real cipher can decrypt them.

Cipher properties (empirically verified — see structure.py / linsolve2.py / feistel.py / ../scratchpad):
- ECB, block-independent. `E(0x0000000000000000) = d6b6a786f2270d56`.
- Word-wise: the two 32-bit halves transform independently (lo = bytes0..3, hi = bytes4..7).
- NONLINEAR over GF(2) (affine solve ≈50% wrong); a single modular multiply (x*odd mod 2^32) also fails.
- Full intra-word diffusion (NOT byte-wise). ARM firmware is little-endian.
- Known anchor: `ECB(ecb754f45cc02a0f) = ASCII "BL14XMNI"` (42 4c 31 34 58 4d 4e 49).

## Where the routine is
The "Flasher" updater implements BOTH encrypt (backup NAND→UPDATE.BAK) and decrypt (apply UPDATE.DAT),
so the cipher (and key) are in it. It lives in the RAW HEAD region of
`/srv/research/incoming/872RU_20230625.img` (sha256 3eb36f5e27fb250a65e5ebe685664d0192e7482d44060f9081b9a70b52398f46),
duplicated every 10 MiB. A 12 MB carve from offset 60 MiB is at
`/tmp/claude-1000/s/259610459525/scratchpad/flasher_region.bin`.
String anchors in that carve (abs offset in the .img = rel + 0x3C00000):
  "Flasher %X.%02X" rel 0x622ffc ; "UPDATE.DAT" rel 0x6208f8 ; "Backuping" rel 0x6229dc ;
  "license data" rel 0x622db5 ; "SecurityCheck" (UTF-16) rel 0x74362c ; "COREDLL" rel 0x2a1236.
It is a WinCE XIP ROM module (ARM, A32). Find the module's load/XIP base so data pointers resolve
(the string abs offsets can anchor it). The `wince_rom_decompressor` tool is at
`~/leaf-carplay-runbook/tools/wince_rom_decompressor/` (Go; run via rootless podman golang image).

## Goal
1. Disassemble the Flasher (capstone, installed for user lloir; or objdump). Locate the 8-byte-block
   cipher loop (encrypt and/or decrypt). Determine the EXACT algorithm + embedded key material.
2. Implement `decrypt(block8)` in Python. VALIDATE it reproduces ALL of: E(0)=d6b6a786f2270d56;
   ECB(ecb754f45cc02a0f)="BL14XMNI"; decrypting UPDATE.BAK == 8252_00016328.bin on aligned regions;
   and matching UPDATE.DAT.dec on its known (non-zero-filled) blocks.
3. Decrypt ALL of UPDATE.DAT → `UPDATE.DAT.FULLDEC`. Report the exact bytes/structure of the
   previously-unknown tail 0x7fb000–0x81f940 (the credsvc/crypto bypass module).

## Constraints
- Originals are READ-ONLY: never modify UPDATE.DAT / UPDATE.BAK / 8252_00016328.bin / the .img.
- Write new artifacts ONLY into the cwd (`/srv/storage/upload/recovered-oct-flash-20261013`):
  `cipher.py`, `UPDATE.DAT.FULLDEC`, and `FINDINGS_update_cipher.md` (algorithm, key, validation).
- Offline only (no network). Do NOT execute any firmware binary. Static analysis + Python only.
