# Leaf QY8252NF emulator — WORKING (2026-12-24)

Boots the user's own firmware; no car needed. Confirmed: boots to the "Share data with Nissan"
consent nag, main UI, and working Nav (reads the map SD, shows roads). Debug shell `00 ti` prints
unit info.

## Build (Fedora deps: meson glib2-devel pixman-devel SDL2-devel mesa-lib*-devel gdb already installed)
  git clone --branch qy8-bridge https://github.com/Lloir/qemu-clarion   # user's fork = QY8/ZE0 enablement
  cd qemu-clarion && mkdir build && cd build
  ../configure --target-list=arm-softmmu --disable-docs --disable-werror
  ninja qemu-system-arm contrib/plugins/libqy8gl.so

## Run (ZE0 board for G214 firmware; clears VEUP so it boots NK1 not the update kernel)
  BOARD=ze0 HEADLESS=1 ./qy8-shell.sh nand_14300243_00016328.bin stock_23-12-2026.img
  # or manual (what I used): qemu-system-arm -M clarion-qy8,board=ze0,dipsw=1,du-dotclk=33333333
  #   -drive if=pflash,format=raw,file=NAND(veup-cleared) -drive if=sd,format=qcow2,file=card.qcow2
  #   -plugin build/contrib/plugins/libqy8gl.so,syms=contrib/plugins/qy8gl-g214.syms,cnf=0x0f:0
  #   -display none -serial unix:serial.sock,server=on,wait=off -qmp unix:qmp.sock,server=on,wait=off -gdb tcp::1234
  # VEUP clear: printf '\x00\x00' | dd of=NAND bs=1 seek=$((0x100010)) conv=notrunc

## Drive it (tools/qy8/)
  shell.py serial.sock 115 "00 ti"      # unit info over debug shell
  tap.py qmp.sock X Y                    # tap screen (800x480); consent OK=(272,447)
  rgba2png.py glframe.bin 800 480 out.png  # screenshot (QY8_GL_FRAME=glframe.bin)

## Captured
- 00 ti: Model QY8252NF, ID Code 14300243, SerialNo 00016328, Navi Gx14ELNI.112, Boot BL14XMNI.102.
- Consent nag + main UI + Nav all reproduce.

## RU-flash attempt (2026-12-24) — the UPDATE flow is NOT supported
Tried to "flash RU": stock NAND with VEUP='Z' (update requested) + the 872RU card (UPDATE.DAT 1GB) as SD,
board=ze0. The update kernel boots but HARD-STALLS at PC 0x13b44 (frozen regs r0=1 r1=0xd59bfe5c, no NAND
writes, no reboot). The emulator's "what works" covers boot/UI/nav/USB/touch — NOT the flash/update path.
So: the emulator RUNS firmware, it does not FLASH it. To run RU in the emulator you need RU as a bootable
64MB NOR dump, which requires decrypting UPDATE.DAT first (the custom-cipher wall) OR dumping a unit that
already has RU flashed. Card size must be a multiple of 512K (RU 9663676928 -> resize to 9664200704).

## RU-flash-in-emulator (2026-12-24) — gets further but can't complete
With UPDATE.DAT placed where the updater searches (\<device>\UPDATE.DAT in device ROOT, devices =
USB Disk/SystemSD/SystemSD2; it was in \UPDATE\ subdir = "UPDATE.DAT not found" / "Flash error" halt),
the stock-NAND update kernel FINDS it and starts processing (reads Configuration Area via SYS_CNF_read),
but then WEDGES: ~30 min at 104% CPU, no NAND write, debug log frozen, no completion. The fork's update/
flash WRITE path isn't modelled well enough to complete a real flash. Update-app anatomy recovered:
0x12adc = find \<dev>\UPDATE.DAT (returns 0 -> "Flash error" @0x13b34 halt); 0x13ae0 = success
("Done. System will be rebooted in %u seconds" -> bl 0x13dd0 reboot); messages incl "Backuping to %s",
"Tap HERE to restore firmware from backup or wait 10 seconds". NAND never written in any attempt.
