#
# Android Go defaults (build/make/target/product/go_defaults.mk + go_defaults_common.mk)
# WITHOUT ro.config.low_ram=true.
#
# Tested on this device: with low_ram=true the framework caps recents at 9 and
# kills cached apps early, so re-launches are cold (~500 ms); with low_ram=false they stay hot
# (~220 ms), with no lmkd kills or crashes. The Go handheld_core_hardware.xml is not used either.
#

PRODUCT_SYSTEM_SERVER_COMPILER_FILTER := speed-profile
PRODUCT_ALWAYS_PREOPT_EXTRACTED_APK := true
PRODUCT_USE_PROFILE_FOR_BOOT_IMAGE := true
PRODUCT_DEX_PREOPT_BOOT_IMAGE_PROFILE_LOCATION := frameworks/base/config/boot-image-profile.txt
PRODUCT_ART_TARGET_INCLUDE_DEBUG_BUILD := false

PRODUCT_PACKAGES += InProcessNetworkStack
PRODUCT_PACKAGES += CellBroadcastAppPlatform
PRODUCT_PACKAGES += CellBroadcastServiceModulePlatform
PRODUCT_PACKAGES += com.android.tethering.inprocess

PRODUCT_MINIMIZE_JAVA_DEBUG_INFO := true

ifneq (,$(filter eng, $(TARGET_BUILD_VARIANT)))
  PRODUCT_DISABLE_SCUDO := true
endif

# lmkd/dexopt/heap props of go_defaults_common.prop (go_defaults.prop has none)
TARGET_SYSTEM_PROP += \
    build/make/target/board/go_defaults_common.prop

TARGET_VNDK_USE_CORE_VARIANT := true
