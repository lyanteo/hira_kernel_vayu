#!/bin/bash
# Pakai: PATH berisi clang r383902b, aarch64-linux-android-4.9 dan arm-linux-androideabi-4.9, lalu ./rakit.sh
set -e
O=${O:-out}
M="make O=$O ARCH=arm64 CC=clang"
$M vayu_user_defconfig
scripts/config --file $O/.config -e IKCONFIG -e IKCONFIG_PROC -e BUILD_ARM64_DT_OVERLAY -d LOCALVERSION_AUTO \
	-e KSU -d KSU_KPROBES_HOOK -e EXFAT_FS
$M olddefconfig
$M -j"$(nproc)" CROSS_COMPILE=aarch64-linux-android- CROSS_COMPILE_ARM32=arm-linux-androideabi- \
	CLANG_TRIPLE=aarch64-linux-gnu- AR=llvm-ar NM=llvm-nm OBJCOPY=llvm-objcopy OBJDUMP=llvm-objdump \
	STRIP=llvm-strip DTC_EXT="$(command -v dtc)"
ls -l $O/arch/arm64/boot/Image
