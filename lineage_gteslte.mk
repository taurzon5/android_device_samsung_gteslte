#
# Copyright (C) 2018 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

LOCAL_PATH := device/samsung/gteslte

# Inherit from those products. Most specific first.
$(call inherit-product, $(LOCAL_PATH)/device.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/product_launched_with_m.mk)

# Android Go defaults for 1.5 GB, but without ro.config.low_ram (see go_nolowram.mk)
$(call inherit-product, $(LOCAL_PATH)/go_nolowram.mk)

# Inherit common Lineage mini phone (18.1 has no common_mini_tablet with telephony).
$(call inherit-product, vendor/lineage/config/common_mini_phone.mk)

# Set those variables here to overwrite the inherited values.
# The panel is a 8" tablet (sw600dp); the phone product only provides telephony
PRODUCT_CHARACTERISTICS := tablet
PRODUCT_NAME := lineage_gteslte
PRODUCT_DEVICE := gteslte
PRODUCT_MODEL := SM-T377W
PRODUCT_BRAND := samsung
PRODUCT_MANUFACTURER := samsung
PRODUCT_GMS_CLIENTID_BASE := android-samsung

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRODUCT_NAME=gteslte \
    PRIVATE_BUILD_DESC="gtesltebmc-user 7.1.1 NMF26X T377WVLU3BRG4 release-keys"

BUILD_FINGERPRINT=samsung/gtesltebmc/gtesltebmc:7.1.1/NMF26X/T377WVLU3BRG4:user/release-keys

