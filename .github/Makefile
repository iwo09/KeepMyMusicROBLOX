SDK_PATH := $(shell xcrun --sdk iphoneos --show-sdk-path)
CC := $(shell xcrun --sdk iphoneos --find clang)

TARGET := arm64-apple-ios15.0
CFLAGS := -target $(TARGET) -isysroot $(SDK_PATH) -fobjc-arc -O2 -fPIC

all: RobloxKeepMusic.dylib

RobloxKeepMusic.dylib: Tweak.m
	$(CC) $(CFLAGS) -shared $< -framework Foundation -framework AVFoundation -o $@

clean:
	rm -f RobloxKeepMusic.dylib
