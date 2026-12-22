TARGET := iphone:clang:latest:15.0
ARCHS = arm64 arm64e

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = IDFVRandom
IDFVRandom_FILES = Tweak.xm
IDFVRandom_CFLAGS = -fobjc-arc
IDFVRandom_FRAMEWORKS = Foundation UIKit AdSupport
IDFVRandom_FILTER = com.atebits.Tweetie2

include $(THEOS_MAKE_PATH)/tweak.mk
