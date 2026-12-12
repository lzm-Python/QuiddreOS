#
# Quiddre Mobile OS 板级配置
# x86_64 虚拟设备，无需真实硬件参数，仅声明架构与分区布局。
# 首次在真机编译时若报架构相关错误，优先检查此文件。
#

TARGET_ARCH          := x86_64
TARGET_ARCH_VARIANT  := x86_64
TARGET_CPU_ABI       := x86_64
TARGET_CPU_ABI2      :=
TARGET_CPU_VARIANT   := generic
TARGET_CPU_SMP       := true

TARGET_USES_64_BIT_BINDER := true

# 动态分区（Android 10+ 默认），方便后续 OTA
BOARD_DYNAMIC_PARTITION_ENABLE := true

# 支持 A/B 无缝更新，OTA 走 update_engine
AB_OTA_UPDATER := true

# 系统镜像文件系统
TARGET_USERIMAGES_USE_EXT4 := true
