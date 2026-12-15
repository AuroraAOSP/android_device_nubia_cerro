#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Install the device-specific retention service with Aurora Interconnect.
ifneq ($(wildcard vendor/aurora-interconnect/zerotier/retention-hal/Android.bp),)
PRODUCT_PACKAGES += aurora_zt_retention aurora_zerotier_system
PRODUCT_SYSTEM_EXT_PROPERTIES += ro.aurora.zerotier.system=true
endif

include device/nubia/cerro/display/qdcm-shadow.mk

# Inherit from nubia sm8650-common
$(call inherit-product, device/nubia/sm8650-common/common.mk)

DEVICE_PATH := device/nubia/cerro

# Audio
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/audio/mixer_paths_pineapple_mtp.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/sku_pineapple/mixer_paths_pineapple_mtp.xml

# Soong
PRODUCT_SOONG_NAMESPACES += \
    $(DEVICE_PATH)

# Overlays
PRODUCT_PACKAGES += \
    SettingsProviderResCerro

# Inherit from proprietary targets
$(call inherit-product, vendor/nubia/cerro/cerro-vendor.mk)

# AuroraOS KernelSU system grant (no CVE; init-domain late-load)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/aurora_ksu_grant/aurora_ksu_grant.rc:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/init/aurora_ksu_grant.rc \
    $(LOCAL_PATH)/aurora_ksu_grant/aurora_ksu_grant.sh:$(TARGET_COPY_OUT_SYSTEM_EXT)/bin/aurora_ksu_grant.sh

# AuroraOS: KernelSU late-load loading chrome + app lockdown
PRODUCT_PACKAGES += AuroraKsuLoading
