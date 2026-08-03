# Generado por herramientas/armar-vendor-completo.sh
LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)
LOCAL_MODULE := vendor_am
LOCAL_SRC_FILES := proprietary/vendor/framework/vendor_am.jar
LOCAL_MODULE_CLASS := JAVA_LIBRARIES
LOCAL_MODULE_SUFFIX := .jar
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/framework
LOCAL_MODULE_OWNER := allwinner
LOCAL_ENFORCE_USES_LIBRARIES := false
LOCAL_VENDOR_MODULE := true
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := framework-res__auto_generated_rro_vendor
LOCAL_SRC_FILES := proprietary/vendor/overlay/framework-res__auto_generated_rro_vendor.apk
LOCAL_MODULE_CLASS := APPS
LOCAL_CERTIFICATE := PRESIGNED
LOCAL_MODULE_SUFFIX := .apk
LOCAL_DEX_PREOPT := false
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/overlay
LOCAL_MODULE_OWNER := allwinner
LOCAL_ENFORCE_USES_LIBRARIES := false
LOCAL_VENDOR_MODULE := true
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := cupid-vendor-symlinks
LOCAL_MODULE_CLASS := FAKE
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_SUFFIX := -timestamp
include $(BUILD_SYSTEM)/base_rules.mk
$(LOCAL_BUILT_MODULE): $(LOCAL_PATH)/symlinks.txt
	@echo "creando symlinks del vendor"
	$(hide) mkdir -p $(dir $@) && touch $@
