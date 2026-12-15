#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

PRODUCT_MAKEFILES := \
    $(LOCAL_DIR)/aurora_cerro.mk \
    $(LOCAL_DIR)/lineage_cerro.mk \
    $(LOCAL_DIR)/uwu_cerro.mk \
    $(LOCAL_DIR)/penguin_cerro.mk

COMMON_LUNCH_CHOICES := \
    aurora_cerro-cp2a-user \
    aurora_cerro-cp2a-userdebug \
    lineage_cerro-bp2a-user \
    lineage_cerro-bp2a-userdebug \
    uwu_cerro-cp2a-user \
    uwu_cerro-cp2a-userdebug \
    penguin_cerro-bp2a-user \
    penguin_cerro-bp2a-userdebug
