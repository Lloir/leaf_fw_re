# Stock-base + CarPlay path analysis (2026-12-26)

Goal pivot: instead of fighting the RU navissan watermark (node-locked, multi-wall), build the
user's OWN image = stock + CarPlay/AA + nag-off, flashed via the stock-restore mechanism.

## Resources (verified, on tower)
- `/srv/storage/upload/leaf-stock-backup/8252_00016328.bin` (64MB) = the flasher's STOCK-RESTORE
  image for this unit, pulled fresh from the Mac SD card (/Volumes/NO NAME). sha256 cbce47fc...
  NOTE: DIFFERS from the old decrypted recovered-oct copy (35ccf4dd) — this SD copy is authoritative.
- `825200016328.dat` (285B) = the unit's licence request, on the SD card. sha256 f8e8fdd5... (matches).
- Mac access: `ssh -i ~/.ssh/leaf_mac_access -o IdentitiesOnly=yes rob@192.168.8.243`; SD = /Volumes/NO NAME.

## Stock-restore image layout (8252_00016328.bin)
Multi-region NAND, each region has a SUM4 checksum header (must recompute after any edit):
- 0x00 reset vector; 0x20 "BL14XMNI.102" bootloader; 0x40 ECEC + 0x80 SUM4.
- 0x1c0000 = NK1 core: ECEC, **94 modules** (decompressable). Contains ActivateCtlDriver.dll,
  DrawOi.exe (display). NO CarPlay/iPod here.
- 0xac0000 = AUI/HMI "**G214ELNI.112**" (ze0 nav HMI) + SUM4, part 470-5130-19. NOT ECEC-parseable
  by wince_rom_decompressor — different (SUM4-wrapped) packaging. **This is the shared next wall.**
- 0x2ae0000 = "AD13XXNI.930" + SUM4, part 470-5507-21 (DSP/audio subsystem?).

## KEY FINDING: CarPlay is navissan-INDEPENDENT (verified via import tables)
- CarPlayFilter.dll imports: COREDLL, ole32 only.
- ufnipod.dll (USB iPhone transport): CEDDK, COREDLL, Errlogdll only.
- UsbIpodMgr.dll: commondll but only CApi_CreateThread / CApi_WaitModuleInitialize (generic utility,
  NOT the licence cipher).
=> The navissan watermark is a GENERAL firmware-licence check, not something CarPlay calls/needs.
   So stock + CarPlay modules => CarPlay with NO watermark (stock never had navissan). Strategy sound.

## The convergent wall (both paths)
Both "disable RU watermark" and "add CarPlay to stock" require reading/modifying the AUI/HMI image
(G214ELNI / G218ENNI), which is SUM4-wrapped and NOT in the ECEC format the decompressor handles.
Cracking that packaging is the next RE task; it unlocks: (a) stock HMI module list (true CarPlay
transplant scope), (b) the watermark draw/LIC gate, (c) where/how CarPlay UI launches.

## Nag removal (independent, known)
Boot "Share data with Nissan" consent: flag CarwingsAgreed / screen AgreeTelematics / Telema CC
object-store (see memory leaf-data-consent-nag). Doable on either base once the HMI is editable.
