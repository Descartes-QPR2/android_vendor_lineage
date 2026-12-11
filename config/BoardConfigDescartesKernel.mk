DESCARTES_INLINE_KERNEL := true
TARGET_KERNEL_CLANG_PATH ?= $(abspath prebuilts/clang/host/$(HOST_PREBUILT_TAG)/clang-r596125)
TARGET_KERNEL_LIBC_SYSROOT_USE ?= host

include vendor/lineage/config/BoardConfigKernel.mk

ifeq ($(BOARD_USES_QCOM_HARDWARE),true)
include hardware/qcom-caf/common/BoardConfigQcom.mk
endif

BUILD_BROKEN_PLUGIN_VALIDATION += soong-lineage-generator soong-lineage-mkdir
PATH_OVERRIDE_SOONG := $(shell echo $(TOOLS_PATH_OVERRIDE))

$(call add_soong_config_namespace,lineageVarsPlugin)
$(foreach v,KERNEL_ARCH KERNEL_BUILD_OUT_PREFIX KERNEL_CROSS_COMPILE KERNEL_MAKE_CMD KERNEL_MAKE_FLAGS KERNEL_PATH PATH_OVERRIDE_SOONG TARGET_KERNEL_CONFIG TARGET_KERNEL_SOURCE TARGET_KERNEL_PLATFORM_TARGET TARGET_PREBUILT_KERNEL_HEADERS,$(call add_soong_config_var,lineageVarsPlugin,$(v)))

include device/lineage/sepolicy/common/sepolicy.mk

BOARD_USES_FULL_RECOVERY_IMAGE ?= true
