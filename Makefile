THEOS_PACKAGE_SCHEME = rootless
TARGET := iphone:clang:16.5:16.0
INSTALL_TARGET_PROCESSES = SpringBoard InCallService

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = ModernCallUI16
ModernCallUI16_FILES = Tweak.xm
ModernCallUI16_CFLAGS = -fobjc-arc
ModernCallUI16_FRAMEWORKS = UIKit Foundation QuartzCore

include $(THEOS_MAKE_PATH)/tweak.mk
