# hira_kernel_vayu

Kernel 4.14.180 untuk POCO X3 Pro (vayu, bhima), dipakai di ROM HiraTeam MIUI 12 Android 10.

Status: tes. OTG belum dipastikan beres.

## Rakit

Toolchain dari AOSP android11-release:

- clang-r383902b
- aarch64-linux-android-4.9
- arm-linux-androideabi-4.9

Paket Ubuntu: `bc bison flex libssl-dev libelf-dev cpio python3 device-tree-compiler`

Masukkan folder `bin` ketiganya ke `PATH`, lalu:

    ./rakit.sh

Hasilnya `out/arch/arm64/boot/Image`. Base dtb dan `vayu-sm8150-overlay.dtbo` ada di `out/arch/arm64/boot/dts`.

Jangan ubah opsi debug di defconfig. Modul audio dan Wi-Fi di vendor bergantung pada susunan struct yang sekarang.

## Perubahan dari MiCode

- KernelSU-Next v1.0.9, hook manual
- modul vendor MIUI diterima tanpa cek versi
- xhci dari 4.14.356
- dwc3-msm: log dan flush saat suspend dibuang
- nt36672c: sentuhan tidak mati lagi setelah config info dibaca
- exFAT di dalam kernel

## Sumber

- [MiCode](https://github.com/MiCode/Xiaomi_Kernel_OpenSource/tree/vayu-r-oss), `vayu-r-oss`, 0c9888a
- [AnymoreProject](https://github.com/AnymoreProject/android_kernel_vayu/tree/16-miui), `16-miui`, 13ec4b0
- [KernelSU-Next](https://github.com/KernelSU-Next/KernelSU-Next), v1.0.9, 2241696

Lisensi GPL-2.0, lihat `COPYING`.
