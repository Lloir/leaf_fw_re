#!/bin/bash
set -u; cd /srv/storage/upload/qemu-clarion
L=/tmp/claude-1000/s/259610459525/scratchpad/linux
timeout "${SECS:-90}" ./build/qemu-system-arm -M clarion-qy8,board=ze0,dipsw=1,du-dotclk=33333333 \
  -kernel "$L/zImage" -dtb "$L/qy8.dtb" -initrd "$L/initramfs.cpio.gz" \
  -append "console=ttySC3,115200 earlycon=scif,mmio16,0xffe43000 rdinit=/init" \
  -nographic -d guest_errors -D "$L/linux_guest.log" 2>&1 | tee "$L/linux_console.log" | head -200
echo "=== DONE boot attempt ==="
