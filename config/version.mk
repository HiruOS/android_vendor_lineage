PRODUCT_VERSION_MAJOR = 17
PRODUCT_VERSION_MINOR = 0

# Increase EVO Version with each major release.
EVO_VERSION_BASE := 12.5
EVO_BUILD_TYPE ?= Official

ifeq ($(EVO_BUILD_TYPE),Official)
else ifeq ($(EVO_BUILD_TYPE),Unofficial)
else
$(error EVO_BUILD_TYPE must be Official or Unofficial. Current value: $(EVO_BUILD_TYPE))
endif

ifeq ($(WITH_GMS),true)
EVO_VERSION := $(EVO_VERSION_BASE)
else
EVO_VERSION := $(EVO_VERSION_BASE)-Vanilla
endif

# Internal version
LINEAGE_VERSION := HiruOS-$(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR)-$(shell date +%Y%m%d)-$(LINEAGE_BUILD)-1.0-$(EVO_BUILD_TYPE)

# Display version
LINEAGE_DISPLAY_VERSION := v1.0-$(shell date +%Y%m%d)

# HiruOS version properties
PRODUCT_PRODUCT_PROPERTIES += \
    ro.hiruos.build.type=$(EVO_BUILD_TYPE) \
    ro.hiruos.build.version=$(LINEAGE_VERSION) \
    ro.hiruos.display.version=$(LINEAGE_DISPLAY_VERSION) \
    ro.hiruos.version=$(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR) \
    ro.modversion=1.0 \
    evolution.updater.uri=https://raw.githubusercontent.com/HiruOS/OTA/main/builds/{device}.json
