# commondll.dll cipher localization — BREAKTHROUGH (2026-12-26)

Legitimate owner repair: restore DAT8 licence activation on own replaced Leaf QY8252NF
head unit. Static analysis only, offline, on copies.

## What was wrong before
Prior briefs assumed the flasher was **ARM A32** and that the DAT8 `.key` cipher lived
only in the compressed/paged navissan flasher, NOT in commondll. Both wrong:
- The code is **Thumb-2** (3909 PUSH{..,lr} vs ~2 ARM STMFD) — Cortex-A9 / ARMv7.
- The `.key` cipher PRIMITIVES are **exported from commondll.dll**, which is an
  **uncompressed XIP module** — directly analysable.

## Authoritative layout (872RU_20230625.img)
WinCE ROM, 3 XIP regions (sig `ECEC`). Region #1 (main OS):
- romstart phys = `0x3e00200`, physfirst VA = `0x88000000`, pTOC VA = `0x88050ff8`, 74 modules.
- VA→phys: `phys = 0x3e00200 + (VA - 0x88000000)`.

commondll.dll:
- e32=`0x8810cb90` o32=`0x8810cb48` loadoff=`0x884d4000` **vbase(ImageBase)=`0x03b90000`**
- ROM stores it at **vbase** (NOT fixed-up to loadoff): internal pointers are `0x03b9xxxx`.
- sect0 (CODE|EXEC|READ `0x60000020`): vsize `0xd16b` rva `0x1000` psize `0xd200`
  dataptr `0x88280000` → phys `0x4080200`. Uncompressed (psize≈vsize).
- sect1 rva `0xf000` (data), sect2 rva `0x10000` (data).
- Extract: `commondll_sect0.bin` = sect0 raw; extract_offset 0 == VA `0x03b91000`
  (== vbase+rva). So VA = 0x03b91000 + extract_offset ; extract_offset = rva - 0x1000.

## Cipher landmarks (verified by exact byte match)
- `"VerUp Secret KEY"` (16 bytes, the 128-bit key) @ VA `0x03b915b8` (extract `0x5b8`).
- CRC32 **reflected** table (poly 0xEDB88320) @ VA `0x03b910d0` (extract `0xd0`).

## Export table (103 exports) — cipher primitives (vbase VA / load VA):
| export | rva | VA(vbase) | VA(load) |
|---|---|---|---|
| CApi_MakeCRC16            | 0x3ae0 | 0x03b93ae0 | 0x884d7ae0 |
| CApi_MakeCRC32            | 0x3b08 | 0x03b93b08 | 0x884d7b08 |
| CApi_GetSecretKeyForVerUp | 0x3b30 | 0x03b93b30 | 0x884d7b30 |
| CApi_SetKeyArrangement    | 0x405c | 0x03b9405c | 0x884d805c |
| CApi_GetKeyArrangement    | 0x407c | 0x03b9407c | 0x884d807c |

(+ CApi_GetSramAllData 0x3840, CApi_GetActiveModuleId 0x3954, CApi_GetUserDataB 0x4454,
CApi_SetUserDataB 0x4478, CApi_ClearSramAllData 0x43a4, etc. Full list via exports.py.)

## Why linear capstone stalls (→ needs Ghidra)
sect0 globals are accessed via a base register (GOT-style) not PC-relative LDR/MOVW-MOVT,
and code/data (inline pools of `0x03b9xxxx` pointers) interleave with heavy 16/32-bit
Thumb mixing. Near-zero PUSH prologues in linear view ⇒ recursive-descent needed.

## NEXT STEP (high confidence)
Load `commondll_sect0.bin` in Ghidra as **ARM:LE:32:v7 (Thumb)**, image base `0x03b91000`
(or load full module at loadoff `0x884d4000` with all 3 sections). Define entry points at
the 5 export RVAs above, auto-analyze, decompile:
1. `CApi_GetSecretKeyForVerUp` → confirm it returns the 16B `"VerUp Secret KEY"`.
2. `CApi_MakeCRC32` / `CApi_MakeCRC16` → confirm poly/init/xorout/reflect.
3. `CApi_SetKeyArrangement` / `CApi_GetKeyArrangement` → the "mode 300-303" permutation.
4. Find the exported en/decrypt that COMBINES key+CRC+arrangement (the `.key`/`.dat`
   transform) — scan remaining 98 exports / callers of the above.
Then reproduce in Python, validate by decrypting the oracle `820500008683.key`, and
re-encrypt a forged plaintext for serial `825200016328` → `825200016328.key`.

## Files (this dir)
- `commondll_sect0.bin` / `sect0_rva0x1000.bin` = code+rdata section (disassemble this)
- `sect1_rva0xf000.bin`, `sect2_rva0x10000.bin` = data sections
- `*.py` = all analysis scripts (parsetoc, o32map, exports, disas_funcs, findcrc, …)
