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
