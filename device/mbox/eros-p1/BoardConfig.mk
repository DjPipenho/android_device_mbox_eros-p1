#
# BoardConfig para ATV-X3PLUS (eros-p1) — Allwinner H616 / sun50iw9p1
#
# La caja se identifica a si misma asi [MEDIDO, del build.prop de vendor]:
#   ro.product.vendor.device   = eros-p1
#   ro.product.vendor.name     = walley
#   ro.product.vendor.model    = ATV-X3PLUS
#   ro.product.vendor.platform = homlet
#   ro.board.platform          = cupid
#   ro.hardware                = sun50iw9p1
#
# OJO: 'eros-p1' es el DISEÑO DE REFERENCIA de Allwinner, no un producto. Otras
# cajas comparten ese nombre con periféricos distintos. Comprobado en esta
# unidad: el HAL de Bluetooth corre pero /sys/class/bluetooth esta VACIO — el
# vendor trae el HAL de la referencia y el chip no existe en esta placa.
# Por eso este device tree apaga explicitamente lo que no esta presente.
#

DEVICE_PATH := device/mbox/eros-p1

# --- Kernel ---------------------------------------------------------------
# El DTS de esta placa NO existe en el arbol del kernel. El unico DTS de caja
# de TV publicado para este SoC es sun50iw9p1-t95-5g.dts, que es OTRA placa.
# Mientras no se escriba el propio, se usa el DTB de fabrica como prebuilt:
# es la fuente de verdad de ESTA placa (PHY, eMMC, IR, LED, display).
TARGET_KERNEL_CONFIG := sun50iw9p1smp_h616_android_defconfig
TARGET_PREBUILT_DTB := $(DEVICE_PATH)/prebuilt/dtb.img
BOARD_MKBOOTIMG_ARGS += --dtb $(TARGET_PREBUILT_DTB)

# --- Comun ----------------------------------------------------------------
include device/allwinner/cupid-common/BoardConfigCommon.mk

# --- Blobs ----------------------------------------------------------------
include vendor/allwinner/cupid-common/BoardConfigVendor.mk

# H_BOX_TS: primer boot con kernel/DTB de stock (probados en esta placa,
# del recovery de fabrica). Evita depender de un arbol de kernel 4.9
# que no esta publicado; el port de kernel nuevo va en una fase posterior.
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/kernel
TARGET_KERNEL_SOURCE :=
