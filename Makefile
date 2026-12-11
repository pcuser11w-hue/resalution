TARGET := iphone:clang:latest:15.0
ARCHS := iphoneos-arm64
THEOS_PACKAGE_SCHEME ?= rootless

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = XResStretch

XResStretch_FILES = Tweak.x
XResStretch_CFLAGS = -fobjc-arc -Wall -Werror
XResStretch_FRAMEWORKS = UIKit CoreGraphics QuartzCore

include $(THEOS_MAKE_PATH)/tweak.mk

SUBPROJECTS += xresstretchprefs
include $(THEOS_MAKE_PATH)/aggregate.mk
