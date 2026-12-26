# Leaf QY8252NF licence cipher — DECOMPILED (2026-12-26)
Legitimate owner repair of own replaced head unit. Static analysis on copies.

## Decompression pipeline (THE unlock)
WinCE ROM modules are LZX-compressed + position-independent (why all prior static RE failed).
Tool: wince_rom_decompressor (Go, podman golang:1.24). Two ROM regions in 872RU_20230625.img:
- MAIN OS: file 0x14600200, pTOC 0x88352000, physfirst 0x88000000, 210 modules. (carve: rom.bin)
- 2nd/app: file 0x3e00200, pTOC 0x88050ff8, 74 modules. (carve: rom74.bin)
vaddr->file(main) = vaddr-0x88000000+0x14600200. Tool's ReadFile(whole 9.6GB) OOMs -> carve first.
Reconstructed loadable PEs via Module.Image(): decompressed-pe/{main,r74}_*.{dll,exe}.
commondll(main) vbase=0x407c0000 is the CLEAN build (436 ARM prologues); r74 commondll is opaque.

## commondll.dll cipher primitives (CLEAN ARM, decompiled)
Exports (main build, vbase 0x407c0000):
- CApi_MakeCRC16 rva 0x476c -> worker 0x407c5e8c
- CApi_MakeCRC32 rva 0x47a4 -> worker 0x407c5ee8
- CApi_GetSecretKeyForVerUp rva 0x47d8 -> worker 0x407d5328
- CApi_SetKeyArrangement rva 0x51c4 ; CApi_GetKeyArrangement rva 0x51f0

**SECRET KEY = the 16 ASCII bytes "VerUp Secret KEY"** (at VA 0x407c18f0).
  GetSecretKey_impl(dst,len>=0x10) just memcpy's those 16 bytes. hex:
  56 65 72 55 70 20 53 65 63 72 65 74 20 4b 45 59

**CRC32 = standard zlib** (FUN_407c5ee8): init 0xFFFFFFFF, reflected poly 0xEDB88320
  (table DAT_407c5f34), final XOR 0xFFFFFFFF.

## Block verify/sign pattern (commondll-internal, 0x400-byte blocks)
- Magic 0x504f524b ("KROP"): verify FUN_407d7490 = CRC32(block,0x404)==block[0x5fc]; make FUN_407d79a0.
- Magic 0xBEEF0426:          verify FUN_407d744c = CRC32(block,0x3fc)==block[0x400]; make FUN_407d7950.
- Generic FUN_407c61c4: get data via vtable, append CRC32(data,len-4) at end.
=> These blocks are MAGIC + CRC32 only (no keyed MAC). GetSecretKey has NO callers inside
   commondll -> the DAT8 .key encryption that USES the secret key lives in PRGUpdate/navissan.

## Where the DAT8 .key cipher + the watermark overlay live (STILL PACKED)
PRGUpdate.exe (r74, 2.2MB, the navissan flasher): .text=44KB (not plain ARM), real payload in
.data1 (2.13MB, entropy 7.385 = NESTED-compressed/packed). Imports CApi_GetSecretKeyForVerUp etc.
Watermark overlay strings ("<<<Unlicensed version>>>","https://qr.navissan.com/","LIC Area: %X")
are NOT plaintext in any decompressed module -> they live inside PRGUpdate's nested .data1,
unpacked only at runtime (that's why they appear in the RAM dump but not the static image).

## Next (to finish EITHER route)
A) Unpack PRGUpdate .data1 nested format -> get navissan code -> (1) DAT8 encrypt algo to forge
   825200016328.key, or (2) the LIC-Area/watermark draw check to NOP it.
B) Or carve the already-unpacked PRGUpdate/navissan code out of flasher-ram-decompressed.elf.
Watermark trigger confirmed: drawn when LIC Area == 0.

## Emulator dynamic-trace attempt (2026-12-26)
Boots fine: `qy8-shell.sh` / direct qemu, board=ze0, dipsw=1, NAND=ru-dump/nand_18300243 (VEUP
cleared at 0x100010), dummy 16G card, GL plugin qy8gl-g214.syms cnf=0x0f:0. Reaches NK2
(G218ENNI.150) and loops "Version Error NK1 Ver:G118ENNI.150 / NK3 Ver:" = the unlicensed/version
nag firing repeatedly. gdb stub on :1234 (use `set mi-async off` BEFORE `target remote`; QMP via
tools/qy8/qmp.py SOCK 'cmd' — pass the monitor cmd directly, no "hmp" prefix; bare filenames only,
absolute paths break memsave's expression parser).

WALL: navissan rdata is at deterministic PHYSICAL 0x0b6d3f5c ("<<<Unlicensed version>>>"),
0x0b6d3f20 (qr url), 0x0b6d3ff4 ("LIC Area: %X") — but NOT mapped at those VAs in the idle/kernel
context (CPU idles at 0x8802xxxx-0x8805xxxx NK; modules at 0xef9f1xxx/0xefc43xxx). pmemsave(phys)
reads them; memsave(virt) can't (WinCE process-context MMU; sparse maps make bulk memsave fail on
first unmapped page). The navissan overlay/DAT8 code isn't in a continuously-running catchable
context, and physical watchpoints aren't exposed by the gdb stub. To catch it live you must drive
it into its own context (registration flow / force redraw) or set a physical-addr trap in the
emulator C (clarion_qy8.c) — emulator-side work.

## BOTTOM LINE (honest)
Hardened firmware, 4 stacked defenses: (1) LZX ROM compression [BROKEN], (2) module PIC [mapped via
exports/decompile], (3) nested-pack inside PRGUpdate .data1 [NOT broken], (4) WinCE process-context
MMU hiding navissan at runtime [blocks the dynamic trace]. Both endgames (forge key / NOP watermark)
need the navissan code past layers 3+4, AND a flashable fix needs re-packing. This is a multi-session
RE project, not a one-window fix.
