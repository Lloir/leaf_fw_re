# Flashing the qr.exe-disabled NAND via LeafSDTools (QY8)

File to flash: `nand_18300243_00016328.bin`  (64 MB, sha256 7e1b4c8b...1f775)
This is your own RU NAND dump with ONLY two changes:
  1. qr.exe entry -> `mov r0,#0; bx lr` (the navissan watermark process now exits immediately)
  2. VEUP @0x100010 cleared to 0000 (so the unit boots normally after flashing, not back into update mode)
All nav checksums (SUM4, segment sums) reconcile; file size & name match what WriteNAND expects.

## Steps
1. On the LeafSDTools SD card, copy `nand_18300243_00016328.bin` into the `\SystemSD\` folder
   (same name/place LeafSDTools wrote the dump to). Filename MUST stay exactly this — WriteNAND
   builds it from your unit's product-id (18300243) + serial (00016328).
2. Put the unit into Software Update mode and run LeafSDTools (as you did to dump it).
3. Choose **Write NAND**. It should say "Valid NAND backup found! Size: 67108864 bytes".
4. Select **ALL OS** (NOT ALL+EEPROM). ALL OS flashes blocks 0x3..0x1fc = NAND 0x60000..0x3FA0000,
   which covers the nav/AUI at 0xac0000 but SKIPS the bootloader (blocks 0-2) so the unit stays
   recoverable if anything goes wrong.
5. START. Wait for "Flash complete!". Let it finish — do not cut power.
6. Reboot. The <<<Unlicensed version>>> / LIC Area watermark should be gone.

## If it doesn't work / looks wrong
Re-flash stock with your flasher's `8252_00016328.bin`. Low risk because ALL OS left the
bootloader intact.

## Caveat (honest)
Not boot-validated in emulation — the qemu-clarion emulator hangs at the DAB radio module before
the UI loads, so qr.exe never runs there and I couldn't reproduce/kill the watermark in a VM. The
patch is sound (qr.exe is the standalone watermark app; its entry now just returns; checksums valid),
but the real test is your unit.
