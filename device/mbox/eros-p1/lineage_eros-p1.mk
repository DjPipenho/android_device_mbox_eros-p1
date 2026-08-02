#
# Producto LineageOS para ATV-X3PLUS (eros-p1)
#

$(call inherit-product, device/mbox/eros-p1/device.mk)
$(call inherit-product, vendor/lineage/config/common_full_tv.mk)

# GApps de TV para ARM 32: el vendor es de 32 bits, no hay lib64.
$(call inherit-product-if-exists, vendor/gapps_tv/arm/arm-vendor.mk)

PRODUCT_NAME := lineage_eros-p1
PRODUCT_DEVICE := eros-p1
PRODUCT_MANUFACTURER := Allwinner
PRODUCT_BRAND := mbox
PRODUCT_MODEL := ATV-X3PLUS

# [MEDIDO] Huella del vendor de fabrica. OJO: es un spoof de Pixel 2 que puso
# el fabricante -'walleye' es el Pixel 2- y encima mal hecho: dice
# user/release-keys mientras el build es eng/test-keys con parche de 2019.
# Una ROM propia deberia usar su PROPIA huella y firmarse con claves de
# release, no heredar este spoof. Se deja documentado, no aplicado.
#   ro.vendor.build.fingerprint=google/walleye/walleye:10/QP1A.191105.004/5908170:user/release-keys
