# Linux on Nissan Leaf QY8252NF head unit — bring-up report (night of 2026-12-26)
SoC: Renesas R-Car M1A / R8A7778 (ARM Cortex-A9) + PowerVR SGX540. Dev target: qemu-clarion
(clarion-qy8, ze0 board). Goal: Linux with touch/audio/BT/radio + UI; dev-in-emulator first.

## RESULT: Linux BOOTS on the head-unit emulator (major milestone)
Mainline Linux 6.6.63 (multi_v7_defconfig + SH timers/SCI/initrd/devtmpfs), custom DTB, busybox initramfs.
Confirmed working in qemu-clarion:
- CPU ARMv7 Cortex-A9 [410fc090]; "Detected Renesas R-Car Gen1 r8a7778".
- Console: earlycon + real ttySC3 on SCIF3 @0xffe43000 (output confirmed on the -serial idx0 = SCIF3).
- Clocksource: sh_tmu ffd80000.timer ch1 (switched to it at 0.03s). Clockevent ch0 (periodic+oneshot).
- GIC delivers IRQs (observed 31 timer IRQ exceptions). GPIO: gpio_rcar 5 banks (ffc40000-44000).
- SCIF driver (SuperH HSCI(F)) probes; initramfs unpacked ("Freeing initrd memory").
Reaches ~0.3s of guest time / "SuperH (H)SCI(F) driver initialized", then stalls.

## EXACT remaining blocker (to reach userspace shell)
After ~0.3s / ~31 timer ticks, periodic timer-interrupt delivery STOPS -> guest time frozen -> next
schedule()/wait hangs. Likely one of:
 (a) GIC interrupt EOI/re-arm cycle: emulator's GIC may not re-deliver the TMU IRQ (SPI 32) after N acks
     for Linux's access pattern (WinCE's OAL works, Linux's gic driver differs);
 (b) a device-probe after SCIF (USB EHCI/OHCI @0xffe70000, MMC/SD, etc.) waiting on an IRQ the emulator
     doesn't raise -> kernel goes NOHZ-idle -> time frozen (looks like a hang);
 (c) an IRQ at ~0.3s routing to a handler that faults (earlier -d int showed one svc->irq->abt).
Note: INTC2 irqpin (fe78001c) is UNMODELED in the emulator; disabled in the DTB (status=disabled) — that
removed one fault source but not this stall.

## How it was brought up (routes + fixes)
1. Machine supports -kernel/-dtb/-append/-initrd but NO auto-FDT; must supply DTB. Console=SCIF3/ttySC3
   (NOT scif0). DRAM: qemu -kernel loader uses machine primary RAM @0x08000000 (128MB) regardless of DTB
   /memory; big DRAM is @0x40000000 (banks 0x40000000/0x58000000) — for later (use all RAM).
2. First DTB via decompile->edit->recompile of r8a7778-bockw.dtb = BROKEN: round-tripping turned phandle
   refs (clocks/interrupts) into integer literals -> TMU clock unresolved -> "no timer". FIX: build DTB
   from SOURCE (r8a7778.dtsi) via the kernel build (make renesas/<board>.dtb) — phandles preserved ->
   TMU clocksource came up.
3. Disabled unmodeled INTC2 (fe78001c) in the DTB.
4. Diagnosed the post-0.3s stall: putchar is NOT spinning (console flushes backlog fine, type=PORT_SCIF
   53, SCxSR=0x60 TDFE|TEND set); the stall is the timer/IRQ delivery stopping after ~31 ticks.

## NEXT STEPS (resume here)
- Trace the GIC: -d int over a longer boot; check whether TMU IRQ (SPI 32) stops being delivered or the
  handler faults; inspect emulator GIC EOI handling (hw/arm/clarion_qy8.c GIC @0xFE430000/0xFE438000,
  arm_gic) for Linux's eoimode. Possibly add/verify the A9 private timer (twd) as an alternative clockevent.
- Identify the post-SCIF initcall that waits (bisect: boot with initcall_debug; add "maxcpus=1 nosmp
  earlycon keep_bootcon"; try disabling USB/MMC nodes in DTB to see if the stall moves).
- Once at a shell: bring up peripherals from the stock WinCE drivers (RE register maps): touch Cypress
  TMA460/TMA616 (I2C), audio SSI (waveapic.dll), DU display framebuffer, radio tomato_RDSTMCDAB (micom/
  I2C), BT (UART HCI). Then a minimal UI (LVGL/Qt kiosk) for media/radio/BT.

## Artifacts (/tmp scratchpad/linux/ — copy to durable before reboot!)
zImage (6.6.63 multi_v7), qy8.dts/qy8.dtb (source-built, INTC2 disabled), initramfs.cpio.gz (busybox),
kbuild.sh/krebuild.sh/dtbuild.sh (container build recipes), bootlinux.sh, boot logs lc*.log, lg*.log.
Kernel tree: scratchpad/linux/linux-6.6.63 (has vmlinux+System.map for symbol resolution).

## UPDATE (03:50) — stall refined
Disabling non-console SCIFs did NOT move the stall -> it's not the scif4/micom probe. initcall_debug shows
the hang is right after sci_init prints "SuperH (H)SCI(F) driver initialized" (no "initcall ... returned").
Console is still earlycon (no "console [ttySC3] enabled"), putchar is confirmed working (not the hang).
ROOT CAUSE (high confidence): the periodic TIMER/GIC interrupt stops being delivered after ~31 ticks
(~0.3s) — -d int shows 31 "Taking exception 5 [IRQ]" then a svc->irq->abort. Scheduler tick dies ->
first schedule()/msleep after sci_init never returns. => emulator GIC interrupt EOI/re-arm (or TMU IRQ
re-raise) cycle doesn't sustain for Linux's gic driver. NEXT: instrument/patch clarion_qy8.c GIC
(0xFE430000 cpu / 0xFE438000 dist) + TMU IRQ (SPI 32) path; verify EOImode (gicv2) handling; or add the
Cortex-A9 TWD private timer as the clockevent (arm,cortex-a9-twd-timer) if the emulator exposes the A9
MPCore peripheral base. Capture the exact abort PC with a correct System.map lookup (awk strtonum failed;
use the python bisect resolver already in scratchpad).
