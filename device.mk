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

$(call inherit-product, $(SRC_TARGET_DIR)/product/languages_full.mk)

# Audio
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/audio/mixer_paths.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths_0.xml \
    $(LOCAL_PATH)/configs/audio/audio_effects.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_effects.xml

PRODUCT_PACKAGES += \
    audio.primary.universal3475 \
    audio.a2dp.default \
    audio.r_submix.default \
    audio.usb.default \
    tinymix \
    android.hardware.audio@6.0-impl \
    android.hardware.audio.effect@6.0-impl

# Boot animation
TARGET_BOOTANIMATION_PRELOAD := true
TARGET_BOOTANIMATION_TEXTURE_CACHE := true
TARGET_SCREEN_HEIGHT := 1280
TARGET_SCREEN_WIDTH := 800

# Bluetooth
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/bluetooth/bt_vendor.conf:system/etc/bluetooth/bt_vendor.conf

PRODUCT_PACKAGES += \
    android.hardware.bluetooth@1.0-service

# Camera
PRODUCT_PACKAGES += \
    camera.universal3475 \
    Camera2

# Graphics
# Device uses high-density artwork where available
PRODUCT_AAPT_CONFIG := large normal
PRODUCT_AAPT_PREF_CONFIG := xhdpi
# A list of dpis to select prebuilt apk, in precedence order.
PRODUCT_AAPT_PREBUILT_DPI := xhdpi hdpi

# Keylayouts
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/keylayout/gpio_keys.kl:system/usr/keylayout/gpio_keys.kl \
    $(LOCAL_PATH)/keylayout/sec_touchscreen.kl:system/usr/keylayout/sec_touchscreen.kl

# Permissions
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.bluetooth_le.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.bluetooth_le.xml \
    frameworks/native/data/etc/android.hardware.camera.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.camera.xml \
    frameworks/native/data/etc/android.hardware.camera.flash-autofocus.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.camera.flash-autofocus.xml \
    frameworks/native/data/etc/android.hardware.sensor.accelerometer.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.accelerometer.xml \
    frameworks/native/data/etc/android.hardware.sensor.proximity.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.proximity.xml \
    frameworks/native/data/etc/android.hardware.telephony.gsm.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.telephony.gsm.xml \
    frameworks/native/data/etc/android.software.midi.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.software.midi.xml \
    frameworks/native/data/etc/handheld_core_hardware.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/handheld_core_hardware.xml \
    frameworks/native/data/etc/android.hardware.ethernet.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.ethernet.xml

# Ramdisk
PRODUCT_PACKAGES += \
    init.target.rc

# Radio
PRODUCT_PACKAGES += \
    libprotobuf-cpp-full \
    libsecril-client \
    modemloader \
    libxml2 \
    rild \
    libril \
    libreference-ril \
    libsecril-client-sap \
    android.hardware.radio@1.1 \
    android.hardware.radio.deprecated@1.0

PRODUCT_COPY_FILES += \
    device/samsung/universal3475-common/configs/init/rild.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/rild.legacy.rc

# Overlays
DEVICE_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay

# Vendor security patch level (most vendor blobs from T377WVLS3BTJ1, the oldest from G550FYXXU1CRF1)
PRODUCT_PROPERTY_OVERRIDES += \
    ro.lineage.build.vendor_security_patch=2018-04-01

# Wi-fi
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/wifi/cred.conf:system/etc/wifi/cred.conf \
    $(LOCAL_PATH)/configs/wifi/wpa_supplicant_overlay.conf:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/wpa_supplicant_overlay.conf \
    $(LOCAL_PATH)/configs/wifi/p2p_supplicant_overlay.conf:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/p2p_supplicant_overlay.conf \
    $(LOCAL_PATH)/configs/wifi/filter_ie:system/etc/wifi/filter_ie

# Swap file on /data
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/swap/swapfile.sh:$(TARGET_COPY_OUT_VENDOR)/bin/swapfile.sh \
    $(LOCAL_PATH)/swap/init.swapfile.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.swapfile.rc

# Properties
-include $(LOCAL_PATH)/system_prop.mk

# Inherit from universal3475-common
$(call inherit-product, device/samsung/universal3475-common/device-common.mk)

# Wi-fi stock inputs are optional by model, but each present model directory must be complete.
# Inputs are supplied outside this component tree; do not substitute generic vendor Wi-fi files.
WIFI_STOCK_ROOT := .local/vendor-wifi/gteslte
WIFI_STOCK_FILES := bcmdhd_apsta.bin bcmdhd_mfg.bin bcmdhd_sta.bin nvram_mfg.txt nvram_net.txt
WIFI_STOCK_T377W := $(WIFI_STOCK_ROOT)/SM-T377W/T377WVLS3BTJ1
WIFI_STOCK_T377T := $(WIFI_STOCK_ROOT)/SM-T377T/T377TUVU1BQI5

ifneq ($(wildcard $(WIFI_STOCK_T377W)/.),)
WIFI_STOCK_T377W_MISSING := $(foreach f,$(WIFI_STOCK_FILES),$(if $(wildcard $(WIFI_STOCK_T377W)/$(f)),,$(f)))
ifneq ($(strip $(WIFI_STOCK_T377W_MISSING)),)
$(error Incomplete SM-T377W Wi-fi input set under $(WIFI_STOCK_T377W); missing: $(WIFI_STOCK_T377W_MISSING))
endif
PRODUCT_COPY_FILES += \
    $(foreach f,$(WIFI_STOCK_FILES),$(WIFI_STOCK_T377W)/$(f):$(TARGET_COPY_OUT_VENDOR)/etc/wifi/gteslte/SM-T377W/$(f)) \
    device/samsung/gteslte/ramdisk/etc/init.gteslte.t377w.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.gteslte.t377w.rc
endif

ifneq ($(wildcard $(WIFI_STOCK_T377T)/.),)
WIFI_STOCK_T377T_MISSING := $(foreach f,$(WIFI_STOCK_FILES),$(if $(wildcard $(WIFI_STOCK_T377T)/$(f)),,$(f)))
ifneq ($(strip $(WIFI_STOCK_T377T_MISSING)),)
$(error Incomplete SM-T377T Wi-fi input set under $(WIFI_STOCK_T377T); missing: $(WIFI_STOCK_T377T_MISSING))
endif
PRODUCT_COPY_FILES += \
    $(foreach f,$(WIFI_STOCK_FILES),$(WIFI_STOCK_T377T)/$(f):$(TARGET_COPY_OUT_VENDOR)/etc/wifi/gteslte/SM-T377T/$(f)) \
    device/samsung/gteslte/ramdisk/etc/init.gteslte.t377t.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.gteslte.t377t.rc
endif

# Call the proprietary setup
$(call inherit-product, vendor/samsung/gteslte/gteslte-vendor.mk)

PRODUCT_SHIPPING_API_LEVEL := 23

# Without this libhidl sleeps 1 s in every getService() call
PRODUCT_ENFORCE_VINTF_MANIFEST_OVERRIDE := true
