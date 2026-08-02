# OJO: PRODUCT_NAME no puede llevar guion. `lunch` parte la cadena por "-", asi
# que `lineage_eros-p1-userdebug` se interpretaba como producto `lineage_eros`,
# version `p1`, variante `userdebug`, y fallaba con el error enganoso
# "Invalid TARGET_PLATFORM_VERSION 'userdebug'".
# PRODUCT_DEVICE si puede llevarlo, y se mantiene en `eros-p1` porque es lo que
# el vendor de fabrica reporta (ro.product.vendor.device).
PRODUCT_MAKEFILES := \
    $(LOCAL_DIR)/lineage_erosp1.mk

COMMON_LUNCH_CHOICES := \
    lineage_erosp1-user \
    lineage_erosp1-userdebug \
    lineage_erosp1-eng
