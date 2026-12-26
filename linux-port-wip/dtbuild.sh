set -e
export DEBIAN_FRONTEND=noninteractive ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf-
apt-get update -qq >/dev/null 2>&1
apt-get install -y -qq build-essential bc bison flex libssl-dev gcc-arm-linux-gnueabihf cpp >/dev/null 2>&1
cd /w/linux-6.6.63
cp /w/qy8-linux.dts arch/arm/boot/dts/renesas/qy8-linux.dts
grep -q 'qy8-linux.dtb' arch/arm/boot/dts/renesas/Makefile || \
  sed -i '1i dtb-$(CONFIG_ARCH_RENESAS) += qy8-linux.dtb' arch/arm/boot/dts/renesas/Makefile
make -s renesas/qy8-linux.dtb 2>&1 | tail -8
cp arch/arm/boot/dts/renesas/qy8-linux.dtb /w/qy8.dtb
echo "DTBDONE $(ls -la /w/qy8.dtb)"
