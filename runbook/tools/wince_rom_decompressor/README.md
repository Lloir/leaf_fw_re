# WinCE ROM LZX decompressor (RU firmware)
Decompresses the ROM-compressed XIP modules in 872RU_20230625.img (and similar Clarion QY8 WinCE7 ROMs).
The `wince/` package is copied from leafsdtools_companion/patch/wince (pure stdlib). main.go dumps all 210
modules' decompressed sections to out/ and greps for licence strings.
Build/run (needs Go >=1.24; a user-local Go was fetched to scratch during the session):
  GOTOOLCHAIN=local GOPROXY=off go run .
ROM container in the image starts at file 0x14600200 (pTOC vaddr 0x88352000; TOCentry stride 0x20;
vaddr->file = vaddr-0x88000000+0x14600200). Verified: ActivateCtlDriver .text -> exactly 0xbed bytes, 66% ARM.
