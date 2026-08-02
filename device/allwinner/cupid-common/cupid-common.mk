#
# Configuracion de producto comun para la plataforma Allwinner "cupid".
# Companion de BoardConfigCommon.mk. Ver ahi el origen de cada valor.
#

COMMON_PATH := device/allwinner/cupid-common

# Android TV: esta plataforma es de cajas de TV (ro.product.vendor.platform=homlet)
$(call inherit-product, device/google/atv/products/atv_base.mk)

# Idiomas
$(call inherit-product, $(SRC_TARGET_DIR)/product/languages_full.mk)

# ABI de 32 bits: el vendor no tiene lib64 (0 archivos, MEDIDO).
#
# NO se hereda core_64_bit_only.mk -- decia lo CONTRARIO de lo que el comentario
# pretendia: ese archivo declara un userspace de 64 bits EXCLUSIVAMENTE
# (zygote64, TARGET_SUPPORTS_32_BIT_APPS=false), y choca con TARGET_ARCH := arm
# del BoardConfig. Sintoma que producia: modulos sin archivo instalado
# ("Unknown installed file for module RSTestBackward19"), porque el empaquetado
# buscaba variantes de 64 bits que este target no genera.
#
# Para ARM de 32 bits puro NO hay nada que heredar: es el comportamiento por
# omision. core_64_bit.mk seria 64+32, y tampoco aplica sin lib64 en el vendor.

PRODUCT_SOONG_NAMESPACES += $(COMMON_PATH)

# --- Propiedades ----------------------------------------------------------
PRODUCT_PROPERTY_OVERRIDES += \
    ro.hardware=sun50iw9p1 \
    ro.board.platform=cupid

# El GSI de phh detecta el marcador /system/phh/secure para endurecer props.
# Aca no hace falta: una ROM propia se firma con claves de release y no
# necesita el truco. Se documenta para que nadie lo copie sin pensar.

# --- Media ----------------------------------------------------------------
# Decodificacion por hardware: los blobs viven en el vendor
# (libOmxVdec/libOmxVenc/libawh264/libawh265/libVE). Son la pieza que hay que
# preservar SI O SI en cualquier salto de version.
PRODUCT_PACKAGES += \
    libstagefrighthw

# --- Control remoto IR ----------------------------------------------------
# El mando NO funciona sin esto. Allwinner puso la cadena entera en /system
# en vez de /vendor, asi que un GSI la borra. Piezas [MEDIDO, docs/12-blobs.md]:
#   /system/bin/multi_ir            demonio que lee el IR crudo e inyecta por uinput
#   /system/lib/libmultiirservice.so  su unica dependencia propietaria
#   16 keylayouts en /system/usr/keylayout/
# Sin multi_ir no existe sunxi-ir-uinput y no llega una sola tecla al framework.
# Hay FUENTE del demonio en allwiner-h313-devs/android_hardware_aw (multi_ir/).
PRODUCT_PACKAGES += \
    multi_ir

PRODUCT_COPY_FILES += \
    $(foreach f,$(wildcard $(COMMON_PATH)/keylayout/*.kl),\
        $(f):$(TARGET_COPY_OUT_SYSTEM)/usr/keylayout/$(notdir $(f)))

# --- Permisos / features --------------------------------------------------
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.ethernet.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.ethernet.xml \
    frameworks/native/data/etc/android.hardware.usb.host.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.usb.host.xml \
    frameworks/native/data/etc/android.software.leanback.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.software.leanback.xml \
    frameworks/native/data/etc/android.hardware.hdmi.cec.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.hdmi.cec.xml

# --- Lo que esta caja NO tiene --------------------------------------------
# [MEDIDO] El vendor de fabrica arranca HALs para hardware inexistente:
# camara, sensores y bluetooth corren sin chip detras. Son superficie de
# ataque sin beneficio. Se apagan a nivel producto.
PRODUCT_SUPPORTS_CAMERA := false
PRODUCT_SUPPORTS_TUNER := false
