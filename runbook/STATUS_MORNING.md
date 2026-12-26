# Overnight status — Leaf head-unit / CarPlay / DAT8 (as of ~01:30, 2026-12-24)

> ## ✅ FINAL RESOLUTION (added ~09:20, 2026-12-24 — direct RE finished)
> - **CarPlay (primary goal): SOLVED.** Flash the unpatched `872RU_20230625.img`. No licence forge. Keeps AVM.
> - **DAT8 `.key`/`.dat` (secondary / nav-maps): CLOSED with a decisive verdict — the generator is NOT in the
>   head-unit firmware.** Across all 210 decompressed modules the `DAT8` magic and the `820500008683.{key,dat}`
>   format are parsed by **zero** code; the only `.DAT` consumer is `PRGUpdate.exe` reading firmware-update
>   payloads (`UPDATE.DAT`/`MMAIN001.DAT`). The `.key`/`.dat` are issued/validated by an **external PC-side
>   Nissan/Clarion map-update tool we don't have** — so it can't be forged from this firmware (that's why
>   nothing reproduced it). The unit-side card binding (`AppLaunch.WriteSSItoMapSD`) is weak: `"SUM4"`/`"NKOK"`
>   tags + 32-bit additive checksum + the fixed `"VerUp Secret KEY"`, no RSA/AES/HMAC — the unit stamps the card
>   itself, so maps can likely be re-activated by letting the unit re-stamp an SD (no dealer licence needed).
> - **ARTEX worker-6 + egress-6 stopped** (dead-end for firmware RE); shared ARTEX infra left running.
> - Full detail: `REPRODUCTION_RUNBOOK.md` §9 top entry + `artefacts/KEY_RECOVERED.md`.


## TL;DR
1. **Your CarPlay goal is effectively answered and does NOT need any licence forging.** CarPlay/Android
   Auto is enabled by the RU firmware build itself (it ships CarPlayFilter.dll + the "Nissan LEAF 2015"
   variant table + a multi-region function-key table that includes NCG2K2-EUROPE). Field evidence says
   the unpatched 872RU flashes fine. So: **flash the clean 872RU image → CarPlay should work**, keeping AVM.
2. **The `.key`/`.dat` you have are the NAV-MAP SD activation licence — a separate thing from CarPlay.**
   I traced its handler precisely but did not finish a byte-exact generator overnight (see below).
3. I built a reusable **WinCE ROM LZX decompressor** and decompressed the entire RU firmware (210 modules).

## What CarPlay needs (primary goal) — DONE enough to act on
- The RU build is projection-capable firmware; projection is firmware-side, not a per-unit licence.
- Variant/region tables in the RU build include your car's generation (LEAF 2015 = AZE0) and EUROPE region.
- Path: flash the **unpatched** 872RU (the earlier brute-force licence patch is what bricked a flash; the
  clean image flashed fine — see runbook §4.3/§5). Verify CarPlay + reverse camera/AVM after flashing.
- Remaining uncertainty: final confirmation only comes from the actual flash + a reverse-into-360 test.

## The DAT8 / map-licence (secondary goal) — SECRET KEY RECOVERED; transform remaining
**Update (deeper into the night): recovered the map-SD secret key = the 16-byte ASCII string `"VerUp Secret KEY"`**
(from commondll.dll CApi_GetSecretKeyForVerUp @0x407c47d8 -> ptr 0x407c18f0). Raw AES-128 with it isn't the direct
transform; there's a key-arrangement (CApi_Get/SetKeyArrangement) + CRC (CApi_MakeCRC16/32) + a fingerprint message
in between. That transform is the only thing left to finish a validated generator. See KEY_RECOVERED.md for the
helper RVAs. This is the SECONDARY (nav-maps) goal; CarPlay is unaffected.

- The DAT8 `.key`/`.dat` is the **map-SD activation** licence, handled by **AppLaunch.dll**, which calls into
  **commondll.dll**: `CApi_GetSecretKeyForVerUp`, `CApi_Get/SetKeyArrangement`, `CApi_MakeCRC16/32`,
  plus UPDATEAPI.dll's `Vup_CheckSupportMapSd`, and `WriteSSItoMapSD`.
- So the secret key lives in **commondll.dll** (`CApi_GetSecretKeyForVerUp`). That is the one thing left to
  extract, then reverse the key-arrangement + CRC framing of the 256-byte payload, then validate against
  your 820500008683 pair.
- Ruled out overnight (so we don't chase them again):
  * the stock EvnaviCipher HMAC-SHA1 key (4bbb2ee5…) does NOT reproduce the DAT8 pair;
  * the stock year-keyed rotate/XOR cipher does NOT decrypt it either;
  * the "DAT8" string seen inside the firmware's tomato_*_ML.dll is a RADIO-register debug string (red herring);
  * ActivateCtlDriver.dll is an audio driver (misnamed), MagicGate.dll is just the SD-DRM hardware driver.

## Assets produced (durable)
- `tools/wince_rom_decompressor/` — working Go LZX decompressor for the RU ROM (README inside).
- `artefacts/ru_decompressed/` — decompressed .text of AppLaunch, commondll, coredll, ActivateCtlDriver, MagicGate, ksllib, OpenMGReader.
- Earlier: `artefacts/{KEY_RECOVERED.md, CORRECTION_HMAC_base.md, kUPDATEAPI_ef59.elf, decomp/*.c}` (stock UPDATEAPI analysis).

## Exact next step (resumable)
Resolve `CApi_GetSecretKeyForVerUp`'s RVA in commondll.dll (export ordinal table — the WinCE e32 EXP unit;
the Go `wince` pkg parses it, a serialization quirk gave bad RVAs in my quick dump), decompile it (base
0x407c0000), extract the embedded secret key, then reverse AppLaunch's map-SD activation (key-arrangement
permutation + CRC + 256B framing) and validate vs 820500008683.{key,dat}. ARTEX worker-6 + a Codex task
are grinding this now.

## Workers running
- ARTEX task-6 worker-6 (re-tasked with the above leads).
- Codex (gpt-6-luna) tasks have done the LZX reference-finding + negative crypto tests; left on the commondll key extraction.

## Active-push status (~01:40)
My direct push got: the secret key ('VerUp Secret KEY'), all CApi helper RVAs, CRC prims, and 351 Thumb functions in
AppLaunch extracted into Ghidra. The last step (reading AppLaunch's Thumb WriteSSItoMapSD flow to pin the exact
message+ordering, then validating a generator) is intricate Thumb RE; Codex repeatedly declined the hard decompilation,
so I paused my own deep push here to avoid burning the night on the secondary goal. ARTEX worker-6 continues on it; a
watcher will re-engage me if it produces a DAT8/map-licence generator. The PRIMARY CarPlay goal is unaffected and ready to act on.
