#!/bin/bash -x

script_dir=$(cd $(dirname $0); pwd)
source_dir=${script_dir}/kernel/kernel-5.10

if [ -d ${script_dir}/output ]; then
	mkdir -p ${script_dir}/output
fi

export CROSS_COMPILE_AARCH64_PATH="${script_dir}/toolchain"
export CROSS_COMPILE_AARCH64="${script_dir}/toolchain/bin/aarch64-buildroot-linux-gnu-"
export UEFI_STMM_PATH="${script_dir}/Linux_for_Tegra/bootloader/standalonemm_optee_t234.bin"

# generate .config file
make -C ${source_dir} ARCH=arm64 LOCALVERSION=-tegra CROSS_COMPILE=${CROSS_COMPILE_AARCH64} O=${script_dir}/output tegra_defconfig

# build kernel
make -C ${source_dir} ARCH=arm64 LOCALVERSION=-tegra CROSS_COMPILE=${CROSS_COMPILE_AARCH64} O=${script_dir}/output -j8 --output-sync=target Image INSTALL_MOD_STRIP=1

# build dtb file
make -C ${source_dir} ARCH=arm64 LOCALVERSION=-tegra CROSS_COMPILE=${CROSS_COMPILE_AARCH64} O=${script_dir}/output -j8 --output-sync=target dtbs INSTALL_MOD_STRIP=1

# build modules
make -C ${source_dir} ARCH=arm64 LOCALVERSION=-tegra CROSS_COMPILE=${CROSS_COMPILE_AARCH64} O=${script_dir}/output -j8 --output-sync=target modules INSTALL_MOD_STRIP=1

# install kernel modules to ${INSTALL_MOD_PATH}
make -C ${source_dir} ARCH=arm64 LOCALVERSION=-tegra CROSS_COMPILE=${CROSS_COMPILE_AARCH64} O=${script_dir}/output modules_install INSTALL_MOD_STRIP=1 INSTALL_MOD_PATH=${script_dir}/output

