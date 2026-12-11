$(call inherit-product, $(SRC_TARGET_DIR)/product/telephony.mk)
$(call inherit-product, vendor/lineage/config/descartes.mk)

PRODUCT_PRODUCT_PROPERTIES += ro.support_one_handed_mode?=true
