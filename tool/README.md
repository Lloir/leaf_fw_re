# leaf-ru-tool — disable navissan qr.exe watermark in the 872RU firmware

Legitimate owner repair / interoperability of your own Clarion QY8252NF head unit.
Produces a flashable 872RU image whose navissan licence/watermark process `qr.exe`
is neutralised, so the `<<<Unlicensed version>>>` / `LIC Area` overlay never draws.

## What it does (pipeline)
1. **Decrypt** `UPDATE.DAT` — it's a "UINF bundle" encrypted with the Flasher's own
   cipher: a 27-round ARX, 8-byte-block, ECB, **keyless** cipher (recovered from
   `PRGUpdate.exe` `FUN_000118e8`; key state is driven only by the round counter).
   Validated: `encrypt(0)=d6b6a786f2270d56`; decrypt(`UPDATE.BAK`)==stock NAND;
   re-encrypt of real blocks reproduces original ciphertext.  (`cipher_fast.py`, numpy, ~69 MB/s)
2. **Locate** the `G218ENNI.150` AUI `.mod` in the decrypted payload.
3. **Patch** qr.exe: its entry (`0d c0 a0 e1 f0 58 2d e9`) -> `00 00 a0 e3 1e ff 2f e1`
   (`mov r0,#0 ; bx lr`), inside the MTCP/LZ4HC-compressed AUI. The affected chunk is
   recompressed and every word-sum checksum is reconciled (chunk wordSum, seg2 drift,
   SUM4) so the loader accepts it. (`./patchqr`, Go)
4. **Re-encrypt** only the changed AUI region (ECB = block-independent) and splice it
   back into `UPDATE.DAT` and, optionally, into the 9 GB `.img`.

## Files
- `leaf_ru_patch.py`  — orchestrator (run this)
- `cipher.py`         — reference codec (readable, self-testing)
- `cipher_fast.py`    — vectorized numpy codec (used by the tool)
- `patchqr`,`navmulti`— prebuilt Go tools (linux/amd64); source in `go/` (build: see below)
- `go/`               — Go source (lz4hc + MTCP/checksum logic + cmds)
- **`872RU_20230625_patched.img`** — the finished flashable image (qr.exe disabled)
- **`UPDATE.DAT`**    — the finished modified bundle (alternative to re-imaging)

## Usage
```
./leaf_ru_patch.py --update-dat <UPDATE.DAT> --out <OUT.DAT> \
                   [--img <872RU.img> --out-img <OUT.img>]
```
Rebuild the Go tools if needed (no native Go required, uses podman):
```
podman run --rm -v "$PWD/go":/src:ro,z -v "$PWD":/out:z -e GOCACHE=/tmp/gocache \
  -e GOFLAGS=-mod=mod golang:1.24 sh -c 'cp -r /src /b && cd /b &&
  go build -o /out/patchqr ./cmd/patchqr && go build -o /out/navmulti ./cmd/navmulti'
```

## Flashing
Write `872RU_20230625_patched.img` the same way you flash the stock 872RU installer,
OR copy `UPDATE.DAT` onto your existing 872RU flashing SD card, replacing the original
`UPDATE.DAT` (same size, so it drops in).

## Honest caveat
Disabling qr.exe removes the **watermark** for certain. Whether CarPlay / Android Auto
then *function* while the unit is unlicensed is **not yet proven** — the emulator hangs
at the DAB-radio module before the UI, so it can't be confirmed in a VM. Test on the unit.
Recovery: re-flash the unmodified 872RU, or restore stock. Only COPIES were modified;
originals (ru-image/, ru-flash-work/, ru-dump/) are untouched.
