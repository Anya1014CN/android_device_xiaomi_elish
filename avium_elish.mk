#
# Copyright (C) 2023 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)

# Device & Maintainer info
AVIUM_MAINTAINER := Anya1014
AVIUM_SETTINGS_SOC_MODEL_NAME := Qualcomm Snapdragon 870
AVIUM_SETTINGS_DEVICE_CODENAME := Xiaomi Pad 5 Pro

# Build options
AVIUM_VERSION_APPEND_TIME_OF_DAY := false
TARGET_INCLUDE_GOOGLEIME := true
TARGET_GOOGLEIME_OVERRIDE_IME := false

# System tweaks
TARGET_FORCE_ENABLE_BLUR := true

# Inherit the Avium Wi-Fi tablet configuration.
$(call inherit-product, vendor/avium/config/common_full_tablet_wifionly.mk)

PRODUCT_CHARACTERISTICS := tablet

# Inherit from elish device
$(call inherit-product, device/xiaomi/elish/device.mk)

PRODUCT_NAME := avium_elish
PRODUCT_DEVICE := elish
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_BRAND := Xiaomi
PRODUCT_MODEL := Xiaomi Pad 5 Pro

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

BUILD_FINGERPRINT := Xiaomi/elish/elish:13/RKQ1.211001.001/V816.0.2.0.TKYCNXM:user/release-keys
