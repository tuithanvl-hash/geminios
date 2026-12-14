ARCHS = armv7
TARGET := iphone:clang:$(or $(SDKVERSION),11.2):10.0
export _THEOS_PLATFORM_DPKG_DEB_COMPRESSION = gzip

include $(THEOS)/makefiles/common.mk

APPLICATION_NAME = GiaiToanAI
GiaiToanAI_FILES = main.m
GiaiToanAI_FRAMEWORKS = UIKit WebKit
GiaiToanAI_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/application.mk
