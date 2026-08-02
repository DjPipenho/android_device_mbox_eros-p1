#!/bin/bash
# Genera vendor/mbox/eros-p1/{Android.mk,BoardConfigVendor.mk,eros-p1-vendor.mk}
# a partir de los blobs ya extraidos.
set -e
DEVICE=eros-p1; VENDOR=mbox
DEVICE_PATH="$(cd "$(dirname "$0")" && pwd)"
V="$DEVICE_PATH/../../../vendor/$VENDOR/$DEVICE"
[ -d "$V/proprietary" ] || { echo "no hay blobs: correr primero extract-files.sh"; exit 1; }

cat > "$V/BoardConfigVendor.mk" <<'EOF'
# Generado por setup-makefiles.sh
EOF

{
  echo "# Generado por setup-makefiles.sh"
  echo "PRODUCT_COPY_FILES += \\"
  (cd "$V/proprietary" && find . -type f | sed 's#^\./##' | sort) | while read -r f; do
    echo "    vendor/$VENDOR/$DEVICE/proprietary/$f:\$(TARGET_COPY_OUT_VENDOR)/$f \\"
  done
  echo ""
} > "$V/$DEVICE-vendor.mk"

cat > "$V/Android.mk" <<'EOF'
# Generado por setup-makefiles.sh
LOCAL_PATH := $(call my-dir)
EOF

echo "generado en $V"
