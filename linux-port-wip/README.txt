Leaf Linux WIP (night 2026-12-26). Linux 6.6.63 BOOTS on qemu-clarion (R8A7778) to ~0.3s then stalls
(timer/GIC IRQ sustain + console-poll; emulator never ran Linux). See ../leaf-dat8-licence/
LINUX_PROJECT_REPORT.md for full details + next steps.
Files: zImage (multi_v7), qy8.dtb/qy8-linux.dts (source-built: INTC2 + non-console SCIFs disabled),
initramfs.cpio.gz (busybox), *.sh build/boot recipes, lc*/int logs.
To boot: qemu-clarion -M clarion-qy8,board=ze0,dipsw=1 -kernel zImage -dtb qy8.dtb -initrd
initramfs.cpio.gz -append "console=ttySC3,115200 earlycon=scif,mmio16,0xffe43000 rdinit=/init" -nographic
NOTE: kernel source tree + vmlinux/System.map were in /tmp (cleared on reboot) - rebuild via kbuild.sh.
