# SPDX-License-Identifier: Apache-2.0

ifneq ($(DESCARTES_VERSION),)
ifneq ($(INTERNAL_OTA_PACKAGE_TARGET),)

DESCARTES_PACKAGE_PREFIX := DescartesOS-$(DESCARTES_VERSION)-$(TARGET_DEVICE)

.PHONY: bacon
bacon: $(INTERNAL_OTA_PACKAGE_TARGET) $(DEFAULT_GOAL)
	$(hide) zip_name=$(DESCARTES_PACKAGE_PREFIX)-$$(date +%Y%m%d).zip; \
	    ln -f $(INTERNAL_OTA_PACKAGE_TARGET) $(PRODUCT_OUT)/$$zip_name && \
	    (cd $(PRODUCT_OUT) && sha256sum $$zip_name > $$zip_name.sha256sum) && \
	    echo "Package Complete: $(PRODUCT_OUT)/$$zip_name"

endif
endif
