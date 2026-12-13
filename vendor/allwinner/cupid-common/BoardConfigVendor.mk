# Generado por herramientas/armar-vendor-completo.sh

# VINTF del vendor de fabrica. Va por estas variables y NO por
# PRODUCT_COPY_FILES para que el build valide la compatibilidad
# vendor<->framework.
DEVICE_MANIFEST_FILE := \
    vendor/allwinner/cupid-common/proprietary/vendor/etc/vintf/manifest.xml \
    vendor/allwinner/cupid-common/proprietary/vendor/etc/vintf/manifest/vendor.display.config@1.0.xml \

DEVICE_MATRIX_FILE := vendor/allwinner/cupid-common/proprietary/vendor/etc/vintf/compatibility_matrix.xml

# Modulos de kernel de fabrica (drivers wifi Realtek + BT Broadcom).
# Nuestro kernel compila 0 .ko; van por su mecanismo dedicado (instala en
# /vendor/lib/modules y genera modules.load). NO por PRODUCT_COPY_FILES:
# los .ko son ELF y el check-elf-files los rechazaria.
BOARD_VENDOR_KERNEL_MODULES += \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/8821cs.ko \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/88x2bs.ko \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/backlight.ko \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/bcm_btlpm.ko \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/bcmdhd.ko \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/dma-buf-test-exporter.ko \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/generic_bl.ko \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/gspca_main.ko \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/lcd.ko \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/mali_kbase.ko \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/rtl_btlpm.ko \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/sprdbt_tty.ko \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/sprdwl_ng.ko \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/tcp_bic.ko \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/tcp_htcp.ko \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/tcp_westwood.ko \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/uvcvideo.ko \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/uwe5622_bsp_sdio.ko \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/videobuf2-core.ko \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/videobuf2-memops.ko \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/videobuf2-v4l2.ko \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/videobuf2-vmalloc.ko \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/xr819.ko \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/xr829.ko \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/xradio_btlpm.ko \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/aic8800_bsp.ko \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/aic8800_btlpm.ko \
    vendor/allwinner/cupid-common/proprietary/vendor/modules/aic8800_fdrv.ko
