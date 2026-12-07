SDK_PATH := $(shell xcrun --sdk iphoneos --show-sdk-path 2>/dev/null)
CC := $(shell xcrun --sdk iphoneos --find clang 2>/dev/null)

TARGET := arm64-apple-ios15.0
CFLAGS := -target $(TARGET) -isysroot $(SDK_PATH) -fobjc-arc -O2 -fPIC

all: RobloxKeepMusic.dylib

RobloxKeepMusic.dylib: Tweak.m
	@test -n "$(SDK_PATH)" || (echo "iOS SDK not found"; exit 1)
	$(CC) $(CFLAGS) -shared $< -framework Foundation -framework AVFoundation -o $@

clean:
	rm -f RobloxKeepMusic.dylib
