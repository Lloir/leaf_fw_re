# Leaf DAT8 licence key — autonomous run (started 2026-12-25 ~23:40)
GOAL: generate 825200016328.key for the replacement unit (prod 18300243 / serial 00016328),
deploy to the map card (via Mac) + copy here. Fallback = key-file only, NEVER auto-flash.

## Plan
1. Locate DAT8 verify/decrypt routine (gdb breakpoint on VerUp key-getter -> catch caller). [IN PROGRESS]
2. Reverse the DAT8 cipher (decrypt + encrypt).
3. Decrypt old 820500008683.key -> plaintext layout.
4. Build new plaintext for 18300243/00016328 -> encrypt -> 825200016328.key.
5. Validate: re-encrypt old plaintext == old .key; emulator boots WITHOUT watermark with new key.
6. Deploy: write 825200016328.key to card via Mac SSH (card must stay in Mac) + copy here.

## Status log
- 23:40 started; gdb trace of CApi_GetSecretKeyForVerUp callers running (locate verify code).
- 00:05 getter bp never fired at boot (0 hits, sanity OK) -> DAT8 decrypt not triggered at normal boot (gated to map-activation) + WinCE per-process DLL relocation makes VA breakpoints unreliable. commondll has no internal getter call (cipher is in flasher, paged). PIVOT: dump guest memory WITH PAGING (-p) while flasher is current process -> modules contiguous by VA -> disassemble flasher DAT8 code.
- 00:12 paged dump (-p) came out identity-mapped (current ctx=kernel SVC, PC 0x8803f744); didn't give per-process VA. BUT emulator DOES reproduce unlicensed state: flasher computed sn=825200016328, "LIC Area: 0", built navissan QR ?v=150&m=30&sn=825200016328 (valid validation oracle). IOM_CheckSMD PASSED yet LIC Area still 0 -> LIC/watermark != SMD; it's the DAT8 layer, but getter not called at boot (LIC determined w/o full .key decrypt, or getter VA relocated). NEXT: get kernel VA->PA map (info mem/tlb) to find flasher code VA from navissan PA 0x76e30000.
- 00:35 page-table walk (2 variants) found 11 user L1 tables (via commondll anchor VA0x40251->PA0x0843c) but NONE map navissan PA 0x76e30000 (per-process mapping missed). getter not called in normal boot. LAST RE ATTEMPT tonight: boot in UPDATE MODE (VEUP=0x5a, not cleared) so the updater runs the DAT8 licence verify -> breakpoint getter(0x402652c0/0xef5c52c0) + rwatch VerUp key(0x402518ec) to catch the cipher. If it fires -> reverse; else -> write full report + begin Linux project scoping.
- 00:40 update-mode ran the AA flasher (card UPDATE.DAT=8.5MB AA, not RU) -> DAT8 navissan verify never ran -> getter 0 hits again. gdb rwatch re-triggered async bug (empty capture). To run the navissan DAT8 verify need RU UPDATE.DAT (1GB) on the card, but Leaf-485 p1 is FULL (~500MB free) -> blocked.
- 00:42 DECISION: DAT8 documented-blocked for tonight after 11 serious routes (see LEAF_DAT8_RE_REPORT.md). CLEAREST NEXT STEP: build a dedicated RU-flash SD (>=2GB free, replicate map-card MBR/hidden area start sector 888833) with RU UPDATE.DAT + 825200016328.dat + decoy .key; boot VEUP=0x5a (update mode); gdb sync (set mi-async off, NO rwatch) hbreak getter 0x402652c0/0xef5c52c0 + sanity 0x4002a9f8; the navissan flasher's DAT8 licence check will call the getter -> capture caller (LR) = DAT8 verify -> disassemble -> reverse cipher -> decrypt 820500008683.key -> rebuild for 18300243/00016328 -> re-encrypt -> validate (re-encrypt old==old; emulator LIC Area!=0) -> deploy to card via Mac. Per user: moving to the queued Linux project next.

## === LINUX PROJECT (started 2026-12-26 ~00:55) ===
GOAL: boot Linux on Leaf QY8252NF (R8A7778/R-Car M1A) in qemu-clarion first. Machine supports
-kernel/-dtb/-append/-initrd but NO auto-FDT (must supply DTB). Plan: prebuilt ARMv7 multi_v7 kernel
(Debian armmp incl shmobile/r8a7778) + custom DTB (base r8a7778-bockw, memory->qemu-clarion map
0x40000000 etc, console ttySC0/SCIF@0xffe40000) + busybox initramfs. Milestone 1 = boot to serial shell.
- 01:00 qemu-clarion README confirms Linux boot UNTESTED (WinCE-only fork; models SCIF/I2C/TMA touch/USB-EHCI+OHCI/SD/GPIO/SGX/DU). Console=SCIF3 @0xffe43000 (ttySC3), SCIF IRQ GIC_SPI 70+n, DRAM banks 0x40000000 & 0x58000000. Milestone1: build mainline 6.6 LTS multi_v7 zImage + custom DTB (r8a7778.dtsi+memory@0x40000000+console ttySC3) + busybox initramfs; boot; capture early console; document gap.
- 01:40 ★ LINUX BOOTS ON THE HEAD-UNIT EMULATOR ★ mainline 6.6.63 multi_v7 + custom qy8.dtb + busybox
  initramfs. Confirmed: "Booting Linux on physical CPU 0x0", ARMv7 Cortex-A9 [410fc090], earlycon scif@
  0xffe43000 WORKS (console flowing on SCIF3), "Detected Renesas R-Car Gen1 r8a7778", initramfs unpacked,
  gpio_rcar probed 5 banks (ffc40000-44000), SuperH SCIF driver initialized. Progresses to driver init.
  GAPS: (1) "timer_probe: no matching timers found" -> running on 100Hz jiffies fallback (slow wall-clock;
  need TMU/CMT timer the emulator drives, or add one). (2) "NR_IRQS: 16" -> GIC not fully wired for Linux.
  (3) qemu placed RAM at 0x08000000 (128MB, machine primary) not my DTB 0x40000000 (qemu rewrote /memory).
  Artifacts in scratchpad/linux: zImage, qy8.dtb, qy8.dts, initramfs.cpio.gz, bootlinux.sh. NEXT: longer
  boot to see if it reaches busybox shell; then fix timer (DTB timer node matching an emulated timer, or
  extend qemu-clarion with a CMT/TMU) + GIC IRQ count; then peripherals (touch TMA/SCIF/audio/BT/radio).
- 01:25 ROUTE 12 (dedicated RU-flash card): built a 4GB card replicating the map-card layout (hidden area
  + p1@sector 888833) with RU UPDATE.DAT(1GB)+825200016328.dat+decoy.key; booted update-mode(VEUP=0x5a).
  RESULT: bootloader still loads "Flasher 1.00 (AA)" (the NAND failsafe/AA flasher), NOT the navissan RU
  flasher -> "MAP SD consistency error". So the navissan DAT8 verify is NOT reachable via generic
  update-mode (it only runs during an actual RU firmware flash from the vendor's RU SD). getter never fired.
  CONCLUSION: navissan DAT8 cipher is not capturable tonight. It's gated (not at normal boot's getter, not
  in generic update-mode) + code is compressed/paged. Needs: (a) capture during a REAL RU flash (feed the
  exact RU flash SD image + trigger its updater), or (b) deep static decompress of the navissan flasher
  blob (NK2 / 40MB region), or (c) the vendor's PC tool (defunct). All multi-session. DAT8 = BLOCKED,
  fully documented (LEAF_DAT8_RE_REPORT.md). The watermark fix for the car is NOT achieved tonight.
