#!/bin/bash
start_time=$(date +%s)
echo "======================================"
echo "Build start: $(date '+%Y-%m-%d %H:%M:%S')"
echo "======================================"

#判断交叉编译工具链是否存在
if [ ! -e "/opt/st/stm32mp2/5.0.15-snapshot/environment-setup-cortexa35-ostl-linux" ]; then
    echo "未在该路径下找到交叉编译器:/opt/st/stm32mp2/5.0.3-snapshot/"
    echo "请先安装交叉编译器:atk-image-openstlinux-weston-stm32mp2.rootfs-x86_64-toolchain-5.0.3-snapshot*.sh"
    exit 1
fi

#配置交叉编译器
source /opt/st/stm32mp2/5.0.15-snapshot/environment-setup-cortexa35-ostl-linux

#导出相关环境变量
export FIP_DEPLOYDIR_ROOT=$PWD/../../FIP_artifacts
export DEPLOYDIR=$FIP_DEPLOYDIR_ROOT/u-boot

make -f $PWD/../Makefile.sdk.stm32mp2 clean -j32
make -f $PWD/../Makefile.sdk.stm32mp2 UBOOT_DEFCONFIG=stm32mp25_defconfig DEVICE_TREE=stm32mp257f-ev1 help -j32
make -f $PWD/../Makefile.sdk.stm32mp2 UBOOT_DEFCONFIG=stm32mp25_defconfig DEVICE_TREE=stm32mp257f-ev1 uboot -j32
make -f $PWD/../Makefile.sdk.stm32mp2 UBOOT_DEFCONFIG=stm32mp25_defconfig DEVICE_TREE=stm32mp257f-ev1 fip -j32

#提示编译结束，请查看具体编译信息
end_time=$(date +%s)
elapsed=$((end_time - start_time))
hours=$((elapsed / 3600))
minutes=$(((elapsed % 3600) / 60))
seconds=$((elapsed % 60))
echo "======================================"
echo "Build end  : $(date '+%Y-%m-%d %H:%M:%S')"
echo "Build cost : ${hours}h ${minutes}m ${seconds}s"
echo "======================================"
