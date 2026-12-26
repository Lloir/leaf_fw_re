set -e
export DEBIAN_FRONTEND=noninteractive
apt-get update -qq
apt-get install -y -qq build-essential bc bison flex libssl-dev libncurses-dev \
  gcc-arm-linux-gnueabihf wget xz-utils device-tree-compiler busybox-static cpio file >/dev/null 2>&1
cd /w
KV=6.6.63
[ -f linux-$KV.tar.xz ] || wget -q https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-$KV.tar.xz
[ -d linux-$KV ] || tar xf linux-$KV.tar.xz
cd linux-$KV
export ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf-
make -s multi_v7_defconfig
# ensure shmobile/r8a7778 + initramfs + devtmpfs + serial sh-sci
scripts/config -e ARCH_RENESAS -e ARCH_R8A7778 -e SERIAL_SH_SCI -e SERIAL_SH_SCI_CONSOLE \
  -e BLK_DEV_INITRD -e DEVTMPFS -e DEVTMPFS_MOUNT -e EARLY_PRINTK
make -s olddefconfig
echo "=== building zImage + renesas dtbs (this takes a while) ==="
make -j"$(nproc)" zImage dtbs 2>&1 | tail -5
cp arch/arm/boot/zImage /w/zImage
ls arch/arm/boot/dts/renesas/r8a7778*.dtb 2>/dev/null | head
cp arch/arm/boot/dts/renesas/r8a7778-bockw.dtb /w/ 2>/dev/null || true
# custom DTB: bockw base, memory->0x40000000, console ttySC3
cp arch/arm/boot/dts/renesas/r8a7778-bockw.dts /w/qy8.dts.src 2>/dev/null || true
cp -r arch/arm/boot/dts/renesas /w/dts-src 2>/dev/null || true
echo "KERNELDONE"
