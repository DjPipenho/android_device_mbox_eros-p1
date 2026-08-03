#
# Producto para ATV-X3PLUS (eros-p1)
#

LOCAL_PATH := device/mbox/eros-p1

$(call inherit-product, device/allwinner/cupid-common/cupid-common.mk)

PRODUCT_SOONG_NAMESPACES += $(LOCAL_PATH)

# [MEDIDO] Esta unidad NO tiene bluetooth: el HAL corre pero
# /sys/class/bluetooth esta vacio.
PRODUCT_SUPPORTS_BLUETOOTH := false

# [MEDIDO] WiFi: chip SSV6006C, modulo ssv6x5x.ko. NO esta en ningun arbol
# publico de kernel; la fuente esta en OpenIPC/ssv6x5x. El .ko de fabrica
# carga contra un kernel recompilado (CRC de MODVERSIONS verificados).
# La caja se usa por ethernet, asi que esto no es bloqueante.

PRODUCT_SHIPPING_API_LEVEL := 29

$(call inherit-product, vendor/allwinner/cupid-common/cupid-common-vendor.mk)

# El kernel es Allwinner 5.4.125 (GKI-R) pero el dispositivo es Q (manifest
# target-level=4). check_vintf no reconcilia esa combo (no compatible kernel
# requirement en FCM 5). El kernel arranca la caja de fabrica; no vamos a
# tocarlo (solo el Linaro 5.3 bootea). Flag oficial de AOSP para kernels legacy
# que no cumplen los requisitos VINTF estrictos; afecta garantias de OTA, no el
# boot. Hermano de los BUILD_BROKEN de vendor legacy.
PRODUCT_OTA_ENFORCE_VINTF_KERNEL_REQUIREMENTS := false
