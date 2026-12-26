# Watermark removal: patch the overlay renderer, NOT qr.exe's entry

## The trap
qr.exe is **load-bearing for the install**. The navissan installer RUNS qr.exe during the
"LEAF 2015+ CarPlay & Android Auto" install to register a per-unit region (`BE14018`,
built at runtime from the product id). NOP-ing qr.exe's CRT entry (`0x2e130`) makes it exit
immediately → `BE14018` never registered → install aborts with **"BE14018 not found"**.

## The fix (surgical)
Leave the entry intact; neutralize only the on-screen **overlay renderer**:
- Function `FUN_00023a8c` (qr.exe VA `0x23a8c`) builds the QR URL / diagnostic / `<<<Unlicensed
  version>>>` text and draws it. It calls only graphics helpers — **no file/registry/flash writes**,
  so it does not do the `BE14018` registration.
- Patch its first instruction to `mov r0,#0 ; bx lr` (`00 00 a0 e3 1e ff 2f e1`).
- Result: `main` still runs (registration happens → install succeeds); the overlay function
  returns immediately → **no watermark drawn**, at install time or at runtime.

Patcher target: AUI ROM offset `0x2e86a8c` (= qr.exe VA `0x23a8c`); CRT entry at ROM `0x2e91130`
is deliberately left unchanged. See `tool/go/cmd/patchqr/main.go`.
