
---
# MAP-SD (DAT8) activation secret key RECOVERED (2026-12-24, overnight)

The nav-map SD activation (your 820500008683.key/.dat) uses a DIFFERENT key from the stock EvnaviCipher HMAC.
Recovered from RU commondll.dll:
- Resolved export CApi_GetSecretKeyForVerUp @ commondll RVA 0x47d8 (vaddr 0x407c47d8) via the e32 export table.
- Decompiled it: it memcpy's 16 bytes from a pointer at 0x407d5398 -> 0x407c18f0, returns length 0x10.
- Those 16 bytes = ASCII **"VerUp Secret KEY"** (56 65 72 55 70 20 53 65 63 72 65 74 20 4b 45 59).

So the map-SD secret key = the literal 16-byte string "VerUp Secret KEY" (same plaintext-embedded pattern as
the "Clarion 20YY Key" strings). It is AES-128-key-sized but raw AES-128 ECB/CBC of the .key/.dat with it does
NOT yield plaintext -> there is a key-arrangement (CApi_Get/SetKeyArrangement) + CRC (CApi_MakeCRC16/MakeCRC32)
layer and a specific message (unit SSI/serial + map ids) in between.

Helper function addresses in commondll.dll (base 0x407c0000) for finishing the transform:
- CApi_GetSecretKeyForVerUp 0x407c47d8   CApi_GetKeyArrangement 0x407c51f0   CApi_SetKeyArrangement 0x407c51c4
- CApi_MakeCRC16 0x407c476c   CApi_MakeCRC32 0x407c47a4   CApi_GetMapSDMemoryCardType 0x407c4cd4
- CApi_ReadPrivateArea 0x407c576c   CApi_GetModelYear 0x407c4a68
Orchestration is in AppLaunch.dll (THUMB, base 0xef640000): WriteSSItoMapSD + Vup_CheckSupportMapSd flow.
REMAINING: decompile the arrangement+CRC+message framing, implement, validate vs 820500008683.{key,dat}.

## Map-SD primitives (decompiled, 2026-12-24)
- CApi_MakeCRC16 -> FUN_407c5e8c(crc_table, data, len)  (real CRC16 in commondll)
- CApi_MakeCRC32 -> FUN_407c5ee8(crc_table, data, len)  (real CRC32 in commondll)
- CApi_Get/SetKeyArrangement: NOT crypto — a mode selector returning/accepting 300..303 (default 0x130=304).
- So the .key/.dat construction = f( "VerUp Secret KEY"(16B), unit SSI/serial + map ids, CRC16/CRC32, arrangement-mode 300..303 ).
  Raw AES-128(key) over .key/.dat is NOT it. Exact assembly is orchestrated in AppLaunch.dll (THUMB @0xef640000),
  functions referencing "WriteSSItoMapSD"/"Vup_CheckSupportMapSd". FINISH: decompile that Thumb flow (mark Thumb via
  odd-address STT_FUNC symbols), recover message+ordering, implement, validate vs 820500008683.{key,dat}.
