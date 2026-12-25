#
# Copyright (C) 2026 Stockish-AOSP
#
# SPDX-License-Identifier: Apache-2.0
#
# Stock AOSP 17 product for Xiaomi Redmi Note 12 4G / 12 4G NFC
# (tapas / topaz, SM6225 / bengal).
#
# System framework and apps are pure AOSP 17. LineageOS / QTI hardware HALs
# and sepolicy are inherited only through device/xiaomi/tapas/device.mk where
# the tapas proprietary vendor blobs require them.
#

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Tapas hardware, vendor blobs and HALs
$(call inherit-product, device/xiaomi/tapas/device.mk)

PRODUCT_NAME := stockish_tapas
PRODUCT_DEVICE := tapas
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_BRAND := Redmi
PRODUCT_MODEL := Redmi Note 12 4G
PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="tapas_global-user 15 AQ3A.240829.003 OS2.0.207.0.VMTMIXM release-keys" \
    BuildFingerprint=Redmi/tapas_global/tapas:15/AQ3A.240829.003/OS2.0.207.0.VMTMIXM:user/release-keys \
    DeviceProduct=tapas
