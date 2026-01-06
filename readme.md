# JetPack 5.1.2(L4T R35.4.1) 内核源代码仓库

## 项目概述

本仓库包含 NVIDIA JetPack 5.1.2 对应的 Jetson Linux (L4T) R35.4.1 版本的 Linux 内核源代码。该版本基于 Linux Kernel 5.10.120-tegra，并针对 NVIDIA Jetson 平台（特别是 Jetson AGX Orin 系列）进行了深度优化和定制，包括 NVIDIA 专有的驱动补丁、设备树支持以及预占式实时内核选项。

JetPack 5.1.2 是 NVIDIA 为边缘 AI、机器人和嵌入式应用推出的最新软件开发套件，支持 Ubuntu 20.04 LTS、多实例 GPU (MIG)、增强的安全特性等。

## 版本信息

- **JetPack 版本**：5.1.2
- **Jetson Linux (L4T) 版本**：R35.4.1
- **Linux Kernel 版本**：5.10.120-tegra（含 NVIDIA Tegra 特定补丁）
- **基础系统**：Ubuntu 20.04 LTS
- **主要支持平台**：NVIDIA Jetson AGX Orin 系列

## 分支信息
- **Branch**： 主分支与MIC-332AO载板兼容

## 获取源代码

1. **从官方下载中心获取**：
   ```bash
   git clone git@github.com:edgehook/AgxOrin-JP5.1.2-kernel.git

2. **获取交叉编译工具链**
   访问[https://developer.nvidia.com/embedded/jetson-linux/bootlin-toolchain-gcc-93]


## 推荐主机环境

- 操作系统: Ubuntu 20.04 LTS 或 Ubuntu 22.04 LTS (x86_64)
- 内存: 至少 16GB RAM
- 存储空间: 至少 100GB 可用磁盘空间

## 主机安装编译依赖包

```bash
sudo apt install build-essential bc flex bison libssl-dev zstd
```

## 设置环境变量
```bash
   export CROSS_COMPILE=toolchain/bin/aarch64-buildroot-linux-gnu-
   export KERNEL_HEADERS=kernel/kernel-jammy-src
   export KERNEL_OUTPUT=output
   export INSTALL_MOD_PATH=Linux_for_Tegra/rootfs
```

## 编译非实时内核
```bash
# generate .config file
make -C kernel/kernel-5.10/ ARCH=arm64 LOCALVERSION=-tegra CROSS_COMPILE=${CROSS_COMPILE} O=output tegra_defconfig

# build kernel
make -C kernel/kernel-5.10/ ARCH=arm64 LOCALVERSION=-tegra CROSS_COMPILE=${CROSS_COMPILE} O=output -j8 --output-sync=target Image INSTALL_MOD_STRIP=1

# build dtb file
make -C kernel/kernel-5.10/ ARCH=arm64 LOCALVERSION=-tegra CROSS_COMPILE=${CROSS_COMPILE} O=output -j8 --output-sync=target dtbs INSTALL_MOD_STRIP=1

# build modules
make -C kernel/kernel-5.10/ ARCH=arm64 LOCALVERSION=-tegra CROSS_COMPILE=${CROSS_COMPILE} O=output -j8 --output-sync=target modules INSTALL_MOD_STRIP=1

# install kernel modules to ${INSTALL_MOD_PATH}
make -C kernel/kernel-5.10/ ARCH=arm64 LOCALVERSION=-tegra CROSS_COMPILE=${CROSS_COMPILE} O=output modules_install INSTALL_MOD_STRIP=1 INSTALL_MOD_PATH=output
```
