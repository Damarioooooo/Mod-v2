TARGET := iphone:clang:latest:15.0
ARCHS := arm64
THEOS_PACKAGE_SCHEME := rootless

include $(THEOS)/makefiles/common.mk

TWEAK_NAME := FR3ModMenu
FR3ModMenu_FILES := Tweak.xm FeatureRuntime.mm
FR3ModMenu_CFLAGS := -fobjc-arc
FR3ModMenu_CCFLAGS := -std=c++17 -fobjc-arc
FR3ModMenu_FRAMEWORKS := UIKit Foundation QuartzCore
FR3ModMenu_LDFLAGS := -Wl,-undefined,dynamic_lookup

include $(THEOS_MAKE_PATH)/tweak.mk

# CI runner migration: Ubuntu hosted runner.

# Rebuild after Objective-C runtime import fix.

# Rebuild with required tweak filter plist.
