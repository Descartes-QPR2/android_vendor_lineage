PRODUCT_SOURCE_ROOT_DIRS += -prebuilts/misc/protobuf_vendorcompat

PRODUCT_BRAND := DescartesOS

DESCARTES_VERSION ?= 2.0-BETA
DESCARTES_BUILD_TYPE ?= UNOFFICIAL
DESCARTES_BOOTANIMATION_WIDTH ?= 1080

PRODUCT_PRODUCT_PROPERTIES += \
    ro.descartes.version=$(DESCARTES_VERSION) \
    ro.descartes.buildtype=$(DESCARTES_BUILD_TYPE)

PRODUCT_COPY_FILES += \
    vendor/lineage/bootanimation/bootanimation_$(DESCARTES_BOOTANIMATION_WIDTH).zip:$(TARGET_COPY_OUT_PRODUCT)/media/bootanimation.zip

PRODUCT_PACKAGES += \
    framework_compatibility_matrix.lineage.xml

PRODUCT_OTA_ENFORCE_VINTF_KERNEL_REQUIREMENTS := false
PRODUCT_BROKEN_VERIFY_USES_LIBRARIES := true

PRODUCT_PACKAGES += \
    Aperture \
    Backgrounds \
    Camelot \
    DeskClock \
    Etar \
    ExactCalculator \
    Glimpse \
    Jelly \
    Recorder \
    Twelve

PRODUCT_PACKAGE_OVERLAYS += vendor/lineage/overlay/common

ifeq ($(WITH_GMS),true)
GMS_MAKEFILE ?= gms_pico.mk
$(call inherit-product, vendor/gms/$(GMS_MAKEFILE))
endif
