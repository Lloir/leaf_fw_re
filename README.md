# leaf_fw_re — Nissan Leaf (Clarion QY8252NF) head-unit firmware reverse engineering

Reverse-engineering the **Clarion QY8252NF** "NissanConnect" head unit (as fitted to the
Nissan Leaf) for **legitimate owner repair and interoperability** — and, specifically, to
remove the **navissan "`<<<Unlicensed version>>>`" watermark** from the `872RU` CarPlay /
Android Auto firmware after a head-unit swap node-locked the licence to the old unit.

> **No proprietary firmware is distributed here.** This repo contains only original
> reverse-engineering: tools, the recovered cipher, analysis scripts and write-ups. Bring
> your own firmware image. See [Legal & ethics](#legal--ethics).

---

## TL;DR — what was achieved

| # | Result |
|---|--------|
| 1 | **Cracked the firmware update cipher** — the `UPDATE.DAT` "UINF bundle" is encrypted with a **27-round, 8-byte-block, ECB ARX cipher that turns out to be *keyless*** (the 4-word key state is driven only by the round counter). Recovered from `PRGUpdate.exe`, validated against known vectors. |
| 2 | **Broke the full firmware stack** — LZX-compressed WinCE XIP ROM → MTCP/LZ4HC AUI container → PE modules, all decompressable and re-packable with correct multi-level checksums. |
| 3 | **Located & neutralised the watermark** — the navissan licence/overlay is a standalone process **`qr.exe`** inside the `G218ENNI` AUI; its entry is patched to `mov r0,#0; bx lr`. |
| 4 | **Built an end-to-end tool** (`tool/`) that decrypts `UPDATE.DAT`, patches `qr.exe`, fixes every checksum, re-encrypts, and rebuilds a flashable image — verified byte-for-byte end to end. |

The cipher is the headline: a fixed-function block cipher recovered from a Ghidra decompile and
re-implemented in ~40 lines of Python (`cipher/cipher.py`), plus a NumPy-vectorized codec that
does **~69 MB/s** (`tool/cipher_fast.py`).

---

## The hardware & firmware

- **Unit:** Clarion `QY8252NF` (NissanConnect / Leaf), Renesas **R-Car M1A `R8A7778`** (ARM Cortex-A9).
- **OS:** Windows CE 5.0 (`WINCE500`), ARMv7, little-endian.
- **Firmware families seen:**
  - `G214ELNI.112` / `G114ELNI` — **stock** (EU), no CarPlay/AA, no navissan.
  - `G218ENNI.150` / `G118ENNI` — **872RU** (RU), adds the full CarPlay + Android Auto projection
    stack (`SmartphoneCC`, `AndroidAutoCC`, `CarPlayFilter`, USB AOAP/CDC) **and** the navissan
    `qr.exe` licence gate.
- **Layers of protection peeled, in order:**
  1. SD **update payload cipher** (ECB ARX) — *cracked, see `cipher/`.*
  2. **LZX** compression of WinCE ROM modules — *decompressed (`runbook/tools/wince_rom_decompressor`).*
  3. **MTCP + LZ4HC** multi-segment AUI container — *parsed & re-packed (`tool/go/patch/qy8consent`).*
  4. Module **PIC / position-independence** — *resolved via exports + headless Ghidra decompile.*

---

## Repository layout

```
tool/            The headline tool: decrypt → patch qr.exe → re-encrypt → flashable image
  leaf_ru_patch.py   orchestrator (one command)
  cipher.py          reference codec (stdlib, self-testing)
  cipher_fast.py     NumPy-vectorized codec (~69 MB/s)
  patchqr-*          prebuilt MTCP/qr.exe patcher (linux+macOS, arm64+amd64)
  go/                Go source: LZX + MTCP/LZ4HC + checksum logic + cmds
cipher/          Update-cipher reverse engineering (brief, findings, solve scripts, reference codec)
docs/            Write-ups: CIPHER_DECOMPILED, commondll primitives, stock-vs-RU CarPlay analysis, reports
                 RU_FLASH_WORK.md: rebuilding the deleted RU flash work files from your own image
research/        Raw analysis scripts (commondll RE, ROM/TOC probes) + ARM disassembly & decompile notes
runbook/         Reproduction runbook + the WinCE LZX ROM decompressor (Go)
linux-port-wip/  Early notes toward booting Linux on the unit (separate experiment)
```

---

## Quick start — patch an 872RU installer

You supply your own `872RU` installer (`UPDATE.DAT`, or the full `.img`). Then:

```bash
cd tool
# patch the bundle (and optionally splice it straight into a copy of the .img)
./leaf_ru_patch.py \
    --update-dat UPDATE.DAT --out OUT.DAT \
    [--img 872RU_20230625.img --out-img 872RU_patched.img]
```

What it does:
1. Decrypts `UPDATE.DAT` (keyless ARX ECB, `cipher_fast.py`).
2. Finds the `G218ENNI.150` AUI and patches `qr.exe`'s entry → `mov r0,#0; bx lr`.
3. Recompresses the affected LZ4HC chunk and reconciles **every** checksum
   (chunk word-sum, segment drift, `SUM4`).
4. Re-encrypts only the changed region (ECB = block-independent) and writes the output(s).

**Requirements:** Python 3 + NumPy (`pip install numpy`). The `patchqr` binary is auto-selected
for your OS/CPU; rebuild from `tool/go/` with the one-liner in `tool/README.md` if you prefer.

> The patcher is **idempotent** — re-running on an already-patched file is a no-op, not an error.

---

## How the cipher was cracked (short version)

1. `UPDATE.DAT` had ~8.0 bits/byte entropy and no plaintext markers → encrypted.
2. A known-plaintext codebook (`UPDATE.BAK` ↔ a decrypted stock NAND) recovered ~99 % by
   block-matching, proving **ECB, block-independent, fixed transform** — but couldn't produce
   *new* ciphertext (needed to re-seal a patch), so the real algorithm was required.
3. The decrypt routine was found in `PRGUpdate.exe` (`FUN_000118e8`) via a headless **Ghidra**
   decompile: a 27-round loop, `ROR 8` / `ROL 3` / add / xor, with a 4-word key state.
4. The key state is seeded to **zero** and advanced only by the round counter — i.e. **keyless**.
5. Validated: `encrypt(0) == d6b6a786f2270d56` (the known `E(0)` vector); `decrypt(UPDATE.BAK)`
   reproduces real stock-NAND bytes; `encrypt(decrypt(x)) == x`; and re-encrypting real blocks
   reproduces their original ciphertext exactly.

See `cipher/cipher.py` for the readable implementation and `docs/CIPHER_DECOMPILED.md` for the
full pipeline.

---

## Status & honest caveats

- **Watermark:** disabling `qr.exe` removes the `<<<Unlicensed version>>>` / `LIC Area` overlay.
- **CarPlay/AA while unlicensed:** **not yet proven on real hardware.** The qemu-clarion emulator
  hangs at the DAB-radio module before the UI, so projection couldn't be exercised in a VM. If the
  licence also gates the *features* (not just the overlay), that's a separate licence-check patch.
- **Recovery:** always keep a stock restore and the unmodified `872RU`. Flashing is reversible.

---

## Legal & ethics

This is reverse engineering of **a device the author owns**, for **repair and interoperability** —
removing a licence watermark that a hardware swap stranded, on firmware the owner already paid for.
That is a legitimate, well-established purpose for RE.

**This repository deliberately contains no vendor firmware** — no NAND dumps, no `UPDATE.DAT`, no
`.img`. Those are Nissan / Clarion / navissan copyrighted works; redistributing them would be wrong
(and they're far too large for GitHub anyway). Everything here is original work: tools, the recovered
algorithm, analysis scripts, and documentation. Use it only on hardware and firmware you own.

---

## Credits

Reverse engineering and tooling by the repository owner, with assistance from Claude Code.
Built on the WinCE ROM-decompressor and the `leafsdtools` / `leafsdtools_companion` ecosystem.
