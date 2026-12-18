#
# Copyright (C) 2023 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# A/B
TARGET_IS_VAB := true

# Is tablet
TARGET_IS_TABLET := true

# Inherit from sm8250-common
$(call inherit-product, device/xiaomi/sm8250-common/kona.mk)

# AAPT
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := xxxhdpi
PRODUCT_AAPT_PREBUILT_DPI := xxxhdpi xxhdpi xhdpi hdpi

# Audio configs
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,$(LOCAL_PATH)/audio/,$(TARGET_COPY_OUT_VENDOR)/etc)

# Boot animation
TARGET_SCREEN_HEIGHT := 2560
TARGET_SCREEN_WIDTH := 1600

# Camera
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/camera/compat_framework_overrides.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/appcompat/compat_framework_overrides.xml

PRODUCT_PACKAGES += \
    libMegviiFacepp-0.5.2 \
    libcamera_dirty_shim \
    libgui_camera_shim \
    libmegface \
    libpiex_shim

# Device-specific settings
PRODUCT_PACKAGES += \
    DSPVolumeSynchronizer

# Fingerprint
TARGET_SUPPORTS_FINGERPRINT := true

PRODUCT_PACKAGES += \
    vendor.xiaomi.hardware.fx.tunnel@1.0.vendor

# GNSS
PRODUCT_PACKAGES += \
    android.hardware.gnss@2.1.vendor

# Parts
PRODUCT_PACKAGES += \
    MiPadParts

PRODUCT_PACKAGES += \
    vendor.xiaomi_elish.peripherals@1.0-service.default

$(call soong_config_set, xiaomi_elish_peripherals, stylus_use_old_driver, true)

# Rootdir
PRODUCT_PACKAGES += \
    init.elish.rc

# RRO Overlays
PRODUCT_PACKAGES += \
    FrameworkResOverlayElish \
    LineageSDKOverlayElish \
    NetworkStackOverlayMIUI \
    SettingsOverlayElish \
    SettingsProviderOverlayElish \
    SystemUIOverlayElish \
    WifiResourcesOverlayElish

# Permissions
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/permissions/elish_no_mobile_data.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/elish_no_mobile_data.xml \
    frameworks/native/data/etc/handheld_core_hardware.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/handheld_core_hardware.xml

# Shipping API level
PRODUCT_SHIPPING_API_LEVEL := 30

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# Inherit from vendor blobs
$(call inherit-product, vendor/xiaomi/elish/elish-vendor.mk)
