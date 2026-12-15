#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

include device/nubia/sm8650-common/BoardConfigCommon.mk

# HIDL
ODM_MANIFEST_FILES += \
    $(DEVICE_PATH)/manifest_odm.xml

# Kernel
TARGET_KERNEL_CONFIG += \
    oem/boards/cerro_diff.config

# Properties
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Security patch
BOOT_SECURITY_PATCH := 2025-12-01
VENDOR_SECURITY_PATCH := $(BOOT_SECURITY_PATCH)

include vendor/nubia/cerro/BoardConfigVendor.mk

# Aurora system transparent proxy SELinux policy.
ifneq ($(wildcard vendor/aurora-proxy/Android.bp),)
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += vendor/aurora-proxy/sepolicy/private
endif

# Aurora ZeroTier identity retention is available when its HAL is staged.
ifneq ($(wildcard vendor/aurora-interconnect/zerotier/retention-hal/Android.bp),)
BOARD_VENDOR_SEPOLICY_DIRS += vendor/aurora-interconnect/zerotier/retention-hal/sepolicy/vendor
SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS += vendor/aurora-interconnect/zerotier/retention-hal/sepolicy/system_ext_public
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += vendor/aurora-interconnect/zerotier/retention-hal/sepolicy/system_ext_private
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += vendor/aurora-interconnect/zerotier/system-network/sepolicy/private
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE += vendor/aurora-interconnect/zerotier/retention-hal/framework_compatibility_matrix.xml
endif
