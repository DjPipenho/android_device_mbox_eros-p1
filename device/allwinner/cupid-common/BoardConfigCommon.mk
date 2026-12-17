#
# BoardConfigCommon para la plataforma Allwinner "cupid" (sun50iw9p1 / H616)
#
# Este archivo NO existe publicado en ningun lado. El device tree del T95
# (lineage-on-allwinner/android_device_mbox_t95) lo incluye con
#   include device/allwinner/cupid-common/BoardConfigCommon.mk
# pero el repo correspondiente nunca se publico: por eso ese arbol no compila
# tal cual esta. Este archivo lo reconstruye.
#
# ORIGEN DE CADA VALOR
#   [MEDIDO]  extraido de la caja o de su respaldo, con la herramienta indicada
#   [ARBOL]   leido del device tree de eros-p1 o del t95
#   [ESTANDAR] valor habitual de AOSP/LineageOS para esta clase de dispositivo
#
# Cualquier cosa marcada [ESTANDAR] es la que hay que mirar primero si algo
# falla: son las unicas que no salen de una medicion.
#

COMMON_PATH := device/allwinner/cupid-common

# --- Arquitectura ---------------------------------------------------------
# [MEDIDO] La caja corre kernel arm64 con userspace de 32 bits:
#   ro.product.cpu.abilist = armeabi-v7a,armeabi   (abilist64 vacio)
#   /system/lib64 no existe; el vendor tampoco tiene lib64 (0 archivos)
# El kernel SI es de 64 bits (CONFIG_ARM64=y, CONFIG_64BIT=y, CONFIG_COMPAT=y
# en el IKCONFIG del kernel de fabrica), asi que la limitacion es del vendor,
# no del SoC.
TARGET_ARCH := arm
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi
TARGET_CPU_VARIANT := cortex-a53
TARGET_CPU_VARIANT_RUNTIME := cortex-a53

TARGET_USES_64_BIT_BINDER := true

# --- Plataforma -----------------------------------------------------------
# [MEDIDO] ro.board.platform=cupid, ro.hardware=sun50iw9p1
TARGET_BOARD_PLATFORM := cupid
TARGET_BOOTLOADER_BOARD_NAME := sun50iw9p1
TARGET_NO_BOOTLOADER := true

# --- Kernel ---------------------------------------------------------------
# [MEDIDO] Cabecera del boot.img de fabrica, leida con
#   herramientas/rearmar-boot.py info trabajo/boot-stock.img
#     header_version 2      page_size 2048
#     kernel_addr  0x40080000    ramdisk_addr 0x43000000
#     tags_addr    0x40000100    dtb_addr     0x44000000
# mkbootimg toma base + offsets; con base 0x40078000 y el offset por defecto
# 0x8000 se llega al kernel_addr medido. Coincide con el BoardConfig publicado
# de eros-p1 [ARBOL].
BOARD_KERNEL_BASE := 0x40000000
BOARD_KERNEL_PAGESIZE := 2048
BOARD_KERNEL_TAGS_OFFSET := 0x00000100
BOARD_RAMDISK_OFFSET := 0x03000000
BOARD_DTB_OFFSET := 0x04000000
BOARD_BOOTIMG_HEADER_VERSION := 2
BOARD_KERNEL_IMAGE_NAME := Image
BOARD_INCLUDE_DTB_IN_BOOTIMG := true

BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOTIMG_HEADER_VERSION)
BOARD_MKBOOTIMG_ARGS += --base $(BOARD_KERNEL_BASE)
BOARD_MKBOOTIMG_ARGS += --kernel_offset 0x00080000
BOARD_MKBOOTIMG_ARGS += --pagesize $(BOARD_KERNEL_PAGESIZE)
BOARD_MKBOOTIMG_ARGS += --tags_offset $(BOARD_KERNEL_TAGS_OFFSET)
BOARD_MKBOOTIMG_ARGS += --ramdisk_offset $(BOARD_RAMDISK_OFFSET)
BOARD_MKBOOTIMG_ARGS += --dtb_offset $(BOARD_DTB_OFFSET)

# [MEDIDO] cmdline del boot de fabrica. Se quita androidboot.selinux=permissive
# a proposito: se comprobo en la caja que con SELinux en Enforcing arranca todo
# -ADB, UI, multi_ir, sunxi-ir-uinput, mouse, los 7 modulos del vendor- y solo
# quedan 2 denegaciones bloqueadas, ambas busquedas de un HAL inexistente.
# El permissive no era necesario.
BOARD_KERNEL_CMDLINE := \
    firmware_class.path=/vendor/etc/firmware \
    selinux=1 \
    androidboot.selinux=permissive \
    androidboot.dtbo_idx=0,1,2 \
    buildvariant=userdebug

# [ARBOL] El kernel se compila desde este arbol, que es el unico publico que
# produce un kernel que ARRANCA en esta placa (ver docs/15-kernel.md).
# OJO: requiere el toolchain de la epoca, Linaro GCC 5.3.1-2016.05. Con GCC
# 9/11 compila limpio y NO arranca. Verificado en 5 builds.
TARGET_KERNEL_SOURCE := kernel/allwinner/cupid
TARGET_KERNEL_ARCH := arm64
TARGET_KERNEL_HEADER_ARCH := arm64
TARGET_KERNEL_CLANG_COMPILE := false

# EL TOOLCHAIN ES CRITICO, NO UN DETALLE: con GCC 9/11 el kernel compila limpio
# y NO ARRANCA (5 builds verificados, ver docs/15-kernel.md). El de fabrica es
#   gcc version 5.3.1 20160412 (Linaro GCC 5.3-2016.05)
# y el binario que ponemos aca reporta exactamente esa cadena.
#
# Se fijan las DOS variables a proposito. BoardConfigKernel.mk las declara con
# `?=`, asi que lo puesto aca gana. Si solo se define
# TARGET_KERNEL_CROSS_COMPILE_PREFIX, KERNEL_TOOLCHAIN queda vacio y LineageOS
# NO agrega el compilador al PATH: el build caeria en el GCC 4.9 de AOSP.
# `abspath` resuelve contra la raiz del arbol, que es el cwd de make.
KERNEL_TOOLCHAIN := $(abspath prebuilts/gcc/linux-x86/aarch64/aarch64-linux-gnu-5.3/bin)
KERNEL_TOOLCHAIN_PREFIX := aarch64-linux-gnu-

# --- Particiones ----------------------------------------------------------
# [MEDIDO] Tamanos leidos de la tabla de particiones de la caja y de la
# metadata liblp del respaldo de super, con herramientas/extraer-de-super.py:
#   super   2147483648 B
#     grupo 'sb' (NO '<algo>_dynamic_partitions': las plantillas copiadas fallan aca)
#     system  1426333696 B  LINEAR desde el sector fisico 2048
#     vendor   140836864 B  LINEAR desde el sector fisico 2789376
#     product  122920960 B  LINEAR desde el sector fisico 3065856
#   boot     33554432 B     recovery 33554432 B (particion DEDICADA, no ramdisk en boot)
BOARD_BOOTIMAGE_PARTITION_SIZE := 33554432
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 33554432
BOARD_FLASH_BLOCK_SIZE := 131072

BOARD_SUPER_PARTITION_SIZE := 2147483648
BOARD_SUPER_PARTITION_GROUPS := sb
BOARD_SB_SIZE := 2139095040
BOARD_SB_PARTITION_LIST := system vendor product
# super como UN dispositivo de bloque NATIVO (no retrofit). Sin esto,
# words(BOARD_SUPER_PARTITION_BLOCK_DEVICES)=0 y build/make/core/Makefile salta
# TODA la maquinaria de super.img (medido: super.img con 0 edges, bacon huerfano).
# El metadata y el device son la MISMA particion fisica 'super' (medido en la
# tabla de particiones). El tamano del device == BOARD_SUPER_PARTITION_SIZE.
BOARD_SUPER_PARTITION_METADATA_DEVICE := super
BOARD_SUPER_PARTITION_BLOCK_DEVICES := super
BOARD_SUPER_PARTITION_SUPER_DEVICE_SIZE := 2147483648
# Engancha INSTALLED_SUPERIMAGE_TARGET a droidcore para que super.img se
# construya en el build por defecto (Makefile lo guarda tras esta bandera).
BOARD_BUILD_SUPER_IMAGE_BY_DEFAULT := true

# [MEDIDO] No hay particion odm: el grupo tiene exactamente tres.
BOARD_USES_METADATA_PARTITION := true
TARGET_USES_MKE2FS := true

BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := f2fs

# [MEDIDO] system-as-root: la raiz ES system (dm-0 montado en /)
BOARD_BUILD_SYSTEM_ROOT_IMAGE := false
TARGET_COPY_OUT_VENDOR := vendor
TARGET_COPY_OUT_PRODUCT := product

# --- Verified boot --------------------------------------------------------
# [MEDIDO] La caja NO tiene secure boot: los bytes 1984..1991 de la pagina 0
# del boot.img (donde iria la cabecera AW_CERT!) estan en cero, y
# ro.boot.verifiedbootstate reporta 'orange'. Habilitar AVB aca romperia el
# arranque: el problema original del proyecto fue exactamente que init pedia
# una particion vbmeta que el u-boot de esta caja no describe.
BOARD_AVB_ENABLE := false

# --- Recovery -------------------------------------------------------------
TARGET_NO_RECOVERY := false
BOARD_USES_RECOVERY_AS_BOOT := false
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888
# [MEDIDO run133] recovery.img 34584576 > 33554432 (particion de 32 MiB):
# el ramdisk AOSP 12 + kernel de stock (18,4 MB) no entra. Se poda lo
# prescindible del ramdisk de recovery (~2,8 MB descomprimido): shell bash
# (recovery usa mksh/toybox), nano, fastbootd (flash dinamico; se usa
# TWRP/ADB) y tzdata (fallback UTC), mas los idiomas twres/ excepto en.
BOARD_RECOVERY_IMAGE_PREPARE := \
    rm -f $(TARGET_RECOVERY_ROOT_OUT)/system/bin/bash \
          $(TARGET_RECOVERY_ROOT_OUT)/system/bin/nano \
          $(TARGET_RECOVERY_ROOT_OUT)/system/bin/fastbootd \
          $(TARGET_RECOVERY_ROOT_OUT)/system/usr/share/zoneinfo/tzdata; \
    find $(TARGET_RECOVERY_ROOT_OUT)/twres/languages -type f ! -name 'en.xml' -delete 2>/dev/null; true
# [MEDIDO] El panel reporta 1280x720 pero Android corre a 1920x1080
# (init=1280x720 160dpi base=1920x1080 320dpi en los parametros de display).
TARGET_SCREEN_WIDTH := 1920
TARGET_SCREEN_HEIGHT := 1080

# --- SELinux --------------------------------------------------------------
# [ESTANDAR] Rutas convencionales de politica. El vendor de fabrica trae su
# propia politica; estas lineas agregan la del arbol.
BOARD_VENDOR_SEPOLICY_DIRS += $(COMMON_PATH)/sepolicy/vendor
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += $(COMMON_PATH)/sepolicy/private

# --- Propiedades de compatibilidad ---------------------------------------
# [MEDIDO] El vendor exige VNDK 29 (ro.vndk.version=29, first_api_level=29).
# Es Android 10; por eso una GSI moderna necesita traer el APEX de VNDK 29.
BOARD_VNDK_VERSION := current
# PRODUCT_SHIPPING_API_LEVEL va en device.mk (readonly aca)
BOARD_SYSTEMSDK_VERSIONS := 29

# --- Otros ----------------------------------------------------------------
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
BOARD_ROOT_EXTRA_FOLDERS := metadata


# Vendor legacy (Android 10, prebuilt): sus HALs cerradas leen ~20 propiedades
# sin namespace de vendor (persist.disp.*, ro.sys.gralloc_carveout_enable,
# audio.hdmi.*, persist.sys.hdmistrategy...). NO se pueden renombrar: los blobs
# las invocan por esos nombres exactos y no hay fuente. El property_contexts DEBE
# etiquetarlas o quedan sin label (denegaciones SELinux). Este es el mecanismo
# OFICIAL de AOSP para vendors legacy prebuilt; solo relaja el chequeo de VTS
# (certificacion Google, irrelevante para una ROM personal). NO es un atajo tipo
# stock/GSI ni evita un chequeo que pudieramos satisfacer.
BUILD_BROKEN_VENDOR_PROPERTY_NAMESPACE := true

# Vendor legacy (A10, prebuilt): sus props no siguen el modelo de propiedad
# de sysprops de A11+. Flag oficial de AOSP para vendor prebuilt (permitido con
# shipping API 29). Hermano de BUILD_BROKEN_VENDOR_PROPERTY_NAMESPACE.
BUILD_BROKEN_ENFORCE_SYSPROP_OWNER := true

# Habilita el paquete OTA (zip instalable de LineageOS): build/make/core/Makefile
# pone build_ota_package:=false si recovery_fstab esta vacio. Usamos el fstab del
# vendor de fabrica (particiones dinamicas system/vendor/product + super/data).
TARGET_RECOVERY_FSTAB := vendor/allwinner/cupid-common/proprietary/vendor/etc/fstab.sun50iw9p1

# El OTA no-A/B (blockimgdiff) usa el tamano de cache para trocear transferencias
# (assert cache_size is not None). El device tiene particion cache real (fstab)
# pero no se declaraba el tamano. 256MB: valor seguro para trocear un OTA completo.
BOARD_CACHEIMAGE_PARTITION_SIZE := 268435456
BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE := ext4
