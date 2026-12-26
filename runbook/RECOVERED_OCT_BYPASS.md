# RECOVERED: October 2026 key-free flash bypass (QY8252NF / unit 00016328)

Status (2026-12-24): **RECOVERED, VERIFIED, 99.1% DECRYPTED.** The lost Oct-2026 "key-free" flash that
bypasses the firmware licence gate was found inside `/srv/storage/upload/Leaf-485-2603-01-full.img` (its
partition 1 is the actual Oct-13/14 flash SD). All artifacts preserved to
**`/srv/storage/upload/recovered-oct-flash-20261013/`** (SHA256SUMS there).

## Artifacts
| File | What it is |
|---|---|
| `8252_00016328.bin` (64 MB) | the unit's ORIGINAL NAND (plaintext): QY8252NF / 14300243 / 00016328; has Carwings/AgreeTelema; ≈ current stock dump (differs only ~14.6 KB tail config/state). |
| `UPDATE.DAT` (8.1 MB) | the MODIFIED firmware payload that was flashed = the bypass. |
| `UPDATE.BAK` (61.5 MB) | encrypted ORIGINAL backup. |
| `AASTART.TXT` | flash log: modules **0x109, 0x11D, 0x120** each reached **stage 4 (complete), no reboot** = successful non-stock flash. |
| `UPDATE.DAT.dec` (8.1 MB) | **decrypted** UPDATE.DAT (99.1%); patch blocks zero-filled. |
| `decrypt.py` / `locate.py` | the codebook decryptor + patch locator. |

## Update-payload encryption — SOLVED (method)
- `UPDATE.DAT`/`UPDATE.BAK` = a **64-bit block cipher in ECB mode**, SAME key for both. `ECB(zero-block) =
  d6b6a786f2270d56` (the "repeating 8-byte pattern" old notes saw). NOT XOR (P^C has many distinct values);
  decrypts real strings (e.g. `ECB(ecb754f45cc02a0f)=P"BL14XMNI"`).
- **Decryption without the key**, via known-plaintext codebook: `UPDATE.BAK` is the encrypted ORIGINAL and
  `8252_00016328.bin` is that same data in PLAINTEXT. Build `codebook = {ciphertext_block -> plaintext_block}`
  by majority-vote over aligned block positions (ECB is position-independent, so value-maps are global).
  Apply to `UPDATE.DAT` → **99.1% (1,054,704 / 1,064,744 blocks) decrypt** to valid WinCE firmware
  (recovered: ECEC, SUM4, NKOK, k.UPDATEAPI, Telema, Carwings, PROD, PhoneBTA.exe, Navi.exe, CRYPT32, credsvc,
  COREDLL, dhcp …).

## Cipher analysis (why the patch bytes resist the codebook) [2026-12-24]
- Decryption-by-codebook is complete and maxed out: both a 64-bit block codebook AND an all-positions
  32-bit word codebook decode exactly **99.06%**; the SAME ~80 KB (10,039 blocks) stays unknown.
- Those unknown blocks = **32-bit words that appear NOWHERE in the original firmware** → genuinely new
  patch code/data, not recoverable by any known-plaintext codebook.
- Cipher characterised: 64-bit block, ECB (ECB(0)=d6b6a786f2270d56), **word-wise** (C[0:4]=F(P[0:4]),
  C[4:8]=G(P[4:8])), **NONLINEAR** (GF(2)-linear solve on 583 K clean aligned pairs fails: 13/100000),
  **not byte-wise** (full diffusion within each 32-bit word), **no TEA/XTEA delta 0x9E3779B9 in firmware**.
  ⇒ inverting an UNSEEN ciphertext block requires the actual algorithm+key, i.e. REVERSING the UPDATE.DAT
  decrypt routine from the firmware (bootloader/updater) — a separate RE task. Clean aligned runs for that
  work: longest at block 0x434235 (589,580 blocks) etc. 1.18 M clean word pairs available.

## The patch — LOCATED + 99% of its MODULE decoded (exact new bytes still encrypted)
- The unknown ~80 KB clusters in the payload tail (biggest at decoded-offsets 0x8185c0, 0x80b018,
  0x7fc318, 0x812988 …), inside a module whose decoded imports are `BCryptGenRandom`,
  `NmrClientAttachProvider`, `netio`, `RegDWORDValue`, near `credsvc.pdb`/`dhcp.pdb`/`CRYPT32` — a
  crypto/network/credential-service module. Strong fit for the licence-bypass core.
- The **10,040 undecryptable blocks (0.9%) are the modification** (plaintext not present in the original NAND).
- They are **one contiguous ~150 KB region at the TAIL of the payload (`0x7fb000`–`0x81f940`)**, immediately
  after the `credsvc.pdb` / `COREDLL` / `dhcp.pdb` modules — i.e. the last payload segment, by the
  credential/crypto services. Consistent with a **replaced/added credential-service-adjacent module** doing
  the licence bypass (NOT a few-byte code poke).
- To read the exact patch bytes we must REVERSE the block cipher (codebook can't cover new plaintext).
  Candidate = EvnaviCipher (per-word rotate by K%31 + XOR-chain, already RE'd); verify by reproducing
  `ECB(0)=d6b6a786f2270d56`. We now have ~6.77M known (P,C) pairs to drive that cryptanalysis.

## Module-diff attempt [2026-12-24] — payload is a WHOLE modified OS region, not a surgical patch
- The decrypted `UPDATE.DAT` is a full OS-ROM image (GWES, DEVMGR, COREDLL, `k.UPDATEAPI.dll`@dec-0xef7a4,
  Antitheft.exe, Failsafe.exe, SDHC, LogDriver, normalize, errhandsvc, credsvc, dhcp …) — ~150 named modules.
- A flat byte-diff vs the original NAND FAILS: only 1/5 probe chunks aligned (delta 0x3e4840) → the payload's
  modules are RELOCATED vs NAND (non-linear layout) → 26,551 "diff" clusters are mostly misalignment noise,
  not trustworthy. So the bypass is NOT a few-byte poke we can read by diffing; it's a broad modified OS image.
- The ONLY reliable localization stays the codebook result: **80 KB of genuinely-new code in the
  credential/crypto/network module (`credsvc`/`CRYPT32`/`dhcp`/`netio`, imports `BCryptGenRandom`,
  `NmrClientAttachProvider`) at the payload tail.** Exact bytes need the cipher reversed (Ghidra on the
  update-decrypt routine) OR per-module (not flat) alignment — both are dedicated RE tasks.
- PRACTICAL takeaway: the "bypass" is effectively the WHOLE `UPDATE.DAT` (re-flashable as-is); there is no
  small isolatable patch to port. Byte-exact understanding is an academic follow-up (Ghidra), not needed to use it.

## Re-deploy (the working bypass, practical path)
- `UPDATE.DAT` is the proven working payload (it flashed to stage 4 in Oct). The Leaf-485 image's p1 is the
  ready-to-use update card (maps + `UPDATE/UPDATE.DAT` + `AASTART.TXT`).
- CAUTION before any re-flash: it writes INTERNAL NAND (not swap-SD-to-revert); forums report limited reflash
  cycles + brick risk. **Back up current NAND with LeafSDTools first.** The unit may skip an update it thinks
  it already applied (state flag) — verify the update-trigger.
- This bypass got the FLASH through but did NOT fix the post-flash MAP-activation slowdown (§14) — still to do.

## Build-our-own-flash-image method (2026-12-24) — PARKED here
Car is STOCK (no RU backup available). Real flash ~30 min on hardware; emulator (TCG) is 5-15x slower
=> a full flash in-emulator would take hours (my 48-min run was only ~early, NOT a dead end; updater
backs up to SD first, writes NAND only at the very end, so "NAND stock for a long time" is normal).

CIPHER CHARACTERIZED (decisive tests in /srv/storage/upload/recovered-oct-flash-20261013/):
 - NOT byte-wise (every out-byte depends on multiple in-bytes).
 - IS word-wise: two independent 32-bit transforms (lo=P[0:4], hi=P[4:8]); ~1.5% conflicts = alignment noise.
 - IS ECB: same plaintext word -> same ciphertext word, position-independent (~0.7% noise).
 - NONLINEAR: GF(2) linear model fails (ok=13/bad=99987) -> cannot invert by matrix.
 - ECB(0)=d6b6a786f2270d56.
ENCRYPT codebook built (plaintext-word -> ciphertext-word, majority vote over UPDATE.BAK<->NAND):
 - 10,347,500 distinct encryptable words; covers 99.081% of stock-NAND words; common patch words all present.

METHOD to make our own image (surgical ECB-repack, no full cipher crack needed for targeted mods):
 1. plaintext = stock NAND (8252_00016328.bin, we have it).
 2. patch plaintext (nag/licence/flags) using words that exist in codebook (99% do).
 3. start from original ciphertext (UPDATE.BAK) and replace ONLY changed words via codebook at same offsets
    (ECB word-wise => changing plaintext word i changes only ciphertext word i; everything else byte-identical).
 4. fix SUM4 over touched modules.  5. wrap in UPDATE container (header 04971cb2 + module table).
 6. licence gate = reuse recovered bypass.
OPEN: (a) SUM4 checksum ALGORITHM not yet reproduced (format known); (b) ~1% exotic words need the real
cipher routine; (c) UPDATE container header/module-table not fully mapped; (d) general encryptor (for
RU-scale changes) = RE the updater's BACKUP path (it ENCRYPTS NAND->UPDATE.BAK, so encrypt routine is in fw).
Scripts: structure.py (byte/word/ECB tests), linsolve2.py (GF2 test), cov.py (scratchpad: coverage/round-trip).
