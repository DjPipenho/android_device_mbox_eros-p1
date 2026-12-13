#
# Producto AOSP TV para H_BOX_TS (eros-p1) — para manifiesto minimo
# (minimal-manifest-twrp twrp-12.1 / Android 12.1), sin vendor/lineage.
# El device.mk ya hereda cupid-common.mk (atv_base + launcher de muestra)
# y cupid-common-vendor.mk (HALs).
#

$(call inherit-product, device/mbox/eros-p1/device.mk)

PRODUCT_NAME := aosp_erosp1
PRODUCT_DEVICE := eros-p1
PRODUCT_MANUFACTURER := Allwinner
PRODUCT_BRAND := mbox
PRODUCT_MODEL := H_BOX_TS
