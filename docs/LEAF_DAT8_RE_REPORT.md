# Nissan Leaf QY8252NF — Activation / "Unlicensed" Watermark RE Report
Unit: Clarion/Xanavi QY8252NF, Renesas R-Car M1A (R8A7778, ARM Cortex-A9) + PowerVR SGX540, WinCE.
Firmware flashed: 872RU "LEAF 2015+ CarPlay & Android Auto", build 2023-06-20, bundle 2023-06-25, region RU/40.
Context: head unit was REPLACED; licence node-locked to the OLD unit; vendor server qr.navissan.com is DEAD.
Owner-driven interoperability/repair of own hardware & own licence. Legitimate; symmetric scheme (no vendor private key).

## 1. Problem
Post-flash the unit boots but shows "<<<Unlicensed version>>>" / "LIC Area: 0" and is BLOCKED in every card
configuration (original map SD / RU SD / no SD). CarPlay+AA+AVM+no-consent-nag all confirmed present in NAND;
the ONLY remaining blocker is the activation watermark.

## 2. Unit identity (for any licence)
Model QY8252NF · Product 18300243 · Serial 00016328 · SN 825200016328 · Region/MAP 40 (0x30 hex shown as m=30).
PROD (prod_*.bin): PRODUCT @0x20 BCD 18300243; SERIAL @0x50 BCD 00016328; model "QY8252NF"; marker "BA!".
Flasher-computed activation params (from emulator RAM): v=150, m=30, sn=825200016328,
QR = https://qr.navissan.com/?v=150&m=30&sn=825200016328 .

## 3. Licence architecture (two layers)
(A) SMD activation record — logical section 0x0B, records "SMD1"/"SMD2" (k.UPDATEAPI Sec_Get/SetUnitSMD,
    ActivateCtlDriver DeviceIoControl IOCTL 0x1110200C). Each = plaintext{tag + 0x22B payload + checksum@0x34}
    encrypted (512B rotate+XOR-chain, K=XOR-fold of a "Clarion 20YY Key" table entry, s=K%31 via 0x08421085).
    Validation on READ = decrypt + tag check + checksum (sub_ef59393c) — LOCAL, no HMAC/PSN inside.
    On the replacement unit section 0x0B is EMPTY (searched all 5 dumps: no SMD1/SMD2). 
    BUT: in-emulator IOM_CheckSMD PASSES (SMD[20160224]==SD-MAP[20160224]) yet LIC Area still 0 —
    => the boot watermark is NOT the SMD layer.
(B) DAT8 licence — <serial>.dat (request, unit-written) + <serial>.key (response, vendor-signed) on the SD.
    Found on the real card: 825200016328.dat (285B, the unit's REQUEST) — but NO .key (vendor dead).
    Oracle (old unit, complete pair): 820500008683.{dat(277B),key(256B)}.
    .dat = "DAT8"(4) + 0x6b @off4 + nonce @off5 (0x12 old / 0x13 new) + encrypted body.
    Cipher: per-file-keyed (zero-run encrypts differently per file: old F(0)=0x90951313, new F(0)=0x3b701312)
    => keystream depends on serial/nonce; single-file empirical crack impossible. NOT AES/TEA/SMD-div31.
    Primitives (commondll, UNCOMPRESSED, base 0x40250000): CApi_GetSecretKeyForVerUp @~0x402652c0 (memcpy 16B
    "VerUp Secret KEY" @0x402518ec), CRC32 rev-poly LUT @0x40251168, CRC16-CCITT, Get/SetKeyArrangement
    (mode 300..303). The DAT8 CIPHER/VERIFIER itself is NOT in commondll (no internal getter call) — it's in
    the flasher (DAT8 magic only @ NAND 0x260c68a, inside the compressed RU-872 flasher blob / NK2).
    Verify behaviour (from decoy capture): the .key is DECRYPTED and the plaintext checked (serial/CRC),
    NOT compared to a precomputed key. So the fix = decrypt old .key -> see plaintext -> rebuild for
    18300243/00016328 -> re-encrypt -> write <sn>.key. Needs the cipher.

## 4. Routes tried & outcomes
- Keep original/valid map card in slot: FAILS (watermark on all cards; gate is unit-side).
- Empirical DAT8 decrypt (XOR/ROL/ROR with VerUp-fold K / per-word C=0x90951313 / 16B key): FAILS (keyed layer).
- .key = simple transform of .dat: FALSE (independent keystreams).
- Change unit identity to match old licence: REJECTED (old licence is a different MODEL 8205, not 8252).
- Static NAND disasm of flasher region: FAILS (flasher .text is compressed/packed; only CRC LUT+strings in clear).
- Decompress NK2 (main OS, header EfG218ENNI.150 + SUM4 @0xac0030): packaged/compressed, not XIP — toolchain
  (wince_rom_decompressor) only unpacks region 0x1c0000 (core OS: commondll/AppLaunch/Failsafe/k.UPDATEAPI stub).
- Emulator physical RAM dump (dump-guest-memory): SUCCESS getting DECOMPRESSED data (flasher strings/QR/PROD at
  PA 0x76e30000), saved flasher-ram-decompressed.elf (1.49GB). But code pages are PAGED (non-contiguous).
- Emulator paged dump (-p): identity-mapped only (capture context was kernel SVC) — no per-process VA layout.
- gdb hbreak CApi_GetSecretKeyForVerUp (0x402652c0 user / 0xef5c52c0 kernel): sanity bp (NKDbgPrintfW) fires,
  getter NEVER fires at normal boot => DAT8 decrypt not triggered at boot (gated to update/map-activation).
- Decoy .key ("ROB_DECOY_KEY_01"x16) on card + boot: firmware READS it into RAM (2 buffers) but does NOT
  decrypt at boot (confirms gating) and does NOT precompute an expected key (confirms decrypt-and-check).
- qemu info mem/info tlb: unsupported on this machine.
- ARM page-table walk of the physical dump (anchor commondll VA0x40251->PA0x0843c): found 11 user L1 tables
  but NONE map the navissan work-buffer PA 0x76e30000 (per-process mapping not captured in anchor set).
- Update-mode trigger (VEUP=0x5a) + getter bp + key rwatch: [result pending / see PROGRESS.md].

## 5. What's proven & what's needed
PROVEN: it's a unit-side, symmetric DAT8 licence; fix = forge 825200016328.key; cipher + oracle in hand;
emulator reproduces the unlicensed state (valid validation oracle).
NEEDED: the DAT8 decrypt/encrypt routine, which lives in the compressed/paged flasher. Remaining routes:
  (a) trigger the verify (update/map-activation path) and single-step the cipher in gdb;
  (b) full ARM page-table walk capturing the FLASHER process context (dump while flasher is current) to carve
      its module by VA; (c) decompress NK2 (reverse its SUM4/packaging) to extract the flasher statically.
Then: implement cipher, decrypt 820500008683.key -> plaintext layout, rebuild for 18300243/00016328,
re-encrypt, VALIDATE (re-encrypt old plaintext == old .key; emulator boots with LIC Area != 0), deploy to card.

## 6. Assets (/srv/storage/upload/leaf-dat8-licence/)
820500008683.{dat,key} (oracle), 825200016328.dat (new request), flasher-ram-decompressed.elf (decompressed
RAM, 1.49GB), flasher-data-0x76e30000.bin, console/mtree, PROGRESS.md (timestamped trail), this report.
Emulator: /srv/storage/upload/qemu-clarion (snapshot=on for the card; scripts in scratchpad/cap/).
Mac SSH: rob@192.168.8.243 (key ~/.ssh/leaf_mac_access) to deploy the final .key to the map card.
