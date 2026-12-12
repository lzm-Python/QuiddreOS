#
# Quiddre Mobile OS 产品定义
# 继承 AOSP 的 x86_64 通用目标，在其上叠加品牌层与桌面层。
#

# 基础目标：AOSP 原生 x86_64 镜像，可在模拟器与 QEMU 中启动
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_x86_64.mk)

# 品牌标识
PRODUCT_NAME        := quiddre_x86_64
PRODUCT_DEVICE      := quiddre_x86_64
PRODUCT_BRAND       := Quiddre
PRODUCT_MODEL       := Quiddre Mobile OS
PRODUCT_MANUFACTURER:= Quiddre

# 构建指纹中区分自有版本
PRODUCT_PROPERTY_OVERRIDES += \
    ro.quiddre.version=0.1.0 \
    ro.quiddre.codename=origin \
    ro.quiddre.build.channel=dev \
    ro.product.marketname=Quiddre Mobile OS

# 桌面层：Quiddre Launcher 作为系统默认桌面
PRODUCT_PACKAGES += \
    QuiddreLauncher

# 框架层：运行时资源覆盖（配色、圆角、字体、壁纸）
PRODUCT_PACKAGES += \
    QuiddreFrameworksOverlay

# 品牌层资源
PRODUCT_COPY_FILES += \
    vendor/quiddre/branding/bootanimation/bootanimation.zip:$(TARGET_COPY_OUT_PRODUCT)/media/bootanimation.zip

# 语言与区域：默认简体中文，保留英文
PRODUCT_LOCALES := zh_CN,en_US
