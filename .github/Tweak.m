#import <Foundation/Foundation.h>
#import <AVFoundation/AVFoundation.h>
#import <objc/runtime.h>

static IMP orig_setCategory_error = NULL;
static IMP orig_setCategory_withOptions_error = NULL;
static IMP orig_setCategory_mode_options_error = NULL;
static IMP orig_setCategory_mode_routeSharingPolicy_options_error = NULL;

static AVAudioSessionCategory sanitizeCategory(AVAudioSessionCategory category) {
    // SoloAmbient는 다른 앱 오디오를 중단시키므로 Ambient로 통일
    if ([category isEqualToString:AVAudioSessionCategorySoloAmbient]) {
        return AVAudioSessionCategoryAmbient;
    }
    return category;
}

static AVAudioSessionCategoryOptions forceMixOptions(AVAudioSessionCategoryOptions options) {
    // 기존 옵션은 유지하되 MixWithOthers 플래그를 항상 포함
    return options | AVAudioSessionCategoryOptionMixWithOthers;
}

// -[AVAudioSession setCategory:error:]
static BOOL hooked_setCategory_error(AVAudioSession *self, SEL _cmd,
                                     AVAudioSessionCategory category,
                                     NSError **outError) {
    AVAudioSessionCategory fixedCat = sanitizeCategory(category);
    AVAudioSessionCategoryOptions fixedOpts = forceMixOptions(0);
    return [self setCategory:fixedCat withOptions:fixedOpts error:outError];
}

// -[AVAudioSession setCategory:withOptions:error:]
static BOOL hooked_setCategory_withOptions_error(AVAudioSession *self, SEL _cmd,
                                                AVAudioSessionCategory category,
                                                AVAudioSessionCategoryOptions options,
                                                NSError **outError) {
    AVAudioSessionCategory fixedCat = sanitizeCategory(category);
    AVAudioSessionCategoryOptions fixedOpts = forceMixOptions(options);
    return ((BOOL (*)(id, SEL, AVAudioSessionCategory, AVAudioSessionCategoryOptions, NSError **))orig_setCategory_withOptions_error)(
        self, _cmd, fixedCat, fixedOpts, outError
    );
}

// -[AVAudioSession setCategory:mode:options:error:]
static BOOL hooked_setCategory_mode_options_error(AVAudioSession *self, SEL _cmd,
                                                     AVAudioSessionCategory category,
                                                     AVAudioSessionMode mode,
                                                     AVAudioSessionCategoryOptions options,
                                                     NSError **outError) {
    AVAudioSessionCategory fixedCat = sanitizeCategory(category);
    AVAudioSessionCategoryOptions fixedOpts = forceMixOptions(options);
    return ((BOOL (*)(id, SEL, AVAudioSessionCategory, AVAudioSessionMode, AVAudioSessionCategoryOptions, NSError **))orig_setCategory_mode_options_error)(
        self, _cmd, fixedCat, mode, fixedOpts, outError
    );
}

// -[AVAudioSession setCategory:mode:routeSharingPolicy:options:error:]
static BOOL hooked_setCategory_mode_routeSharingPolicy_options_error(
    AVAudioSession *self, SEL _cmd,
    AVAudioSessionCategory category,
    AVAudioSessionMode mode,
    AVAudioSessionRouteSharingPolicy policy,
    AVAudioSessionCategoryOptions options,
    NSError **outError) {

    AVAudioSessionCategory fixedCat = sanitizeCategory(category);
    AVAudioSessionCategoryOptions fixedOpts = forceMixOptions(options);
    return ((BOOL (*)(id, SEL, AVAudioSessionCategory, AVAudioSessionMode, AVAudioSessionRouteSharingPolicy, AVAudioSessionCategoryOptions, NSError **))orig_setCategory_mode_routeSharingPolicy_options_error)(
        self, _cmd, fixedCat, mode, policy, fixedOpts, outError
    );
}

static void replaceMethodIMP(Class cls, SEL sel, IMP replacement, IMP *outOrig) {
    Method m = class_getInstanceMethod(cls, sel);
    if (!m) return;
    IMP existing = method_getImplementation(m);
    if (existing == replacement) return;
    *outOrig = method_setImplementation(m, replacement);
}

__attribute__((constructor))
static void RobloxAudioMixInit(void) {
    Class audioSessionClass = objc_getClass("AVAudioSession");
    if (!audioSessionClass) return;

    replaceMethodIMP(audioSessionClass,
                     @selector(setCategory:error:),
                     (IMP)hooked_setCategory_error,
                     &orig_setCategory_error);

    replaceMethodIMP(audioSessionClass,
                     @selector(setCategory:withOptions:error:),
                     (IMP)hooked_setCategory_withOptions_error,
                     &orig_setCategory_withOptions_error);

    replaceMethodIMP(audioSessionClass,
                     @selector(setCategory:mode:options:error:),
                     (IMP)hooked_setCategory_mode_options_error,
                     &orig_setCategory_mode_options_error);

    replaceMethodIMP(audioSessionClass,
                     @selector(setCategory:mode:routeSharingPolicy:options:error:),
                     (IMP)hooked_setCategory_mode_routeSharingPolicy_options_error,
                     &orig_setCategory_mode_routeSharingPolicy_options_error);
}
