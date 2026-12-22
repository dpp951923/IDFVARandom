#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <AdSupport/AdSupport.h>

static NSString *gNGIDFV;
static NSString *gNGIDFA;

%hook UIDevice

- (NSUUID *)identifierForVendor {
    NSUUID *originalValue = %orig;

    NSLog(@"[IDFVRandom] Original IDFV: %@", originalValue.UUIDString);

    if (gNGIDFV.length > 0) {
        NSUUID *fakeValue = [[NSUUID alloc] initWithUUIDString:gNGIDFV];
        NSLog(@"[IDFVRandom] Fake IDFV: %@", gNGIDFV);
        return fakeValue;
    }

    return originalValue;
}

%end

%hook ASIdentifierManager

- (NSUUID *)advertisingIdentifier {
    NSUUID *originalValue = %orig;

    NSLog(@"[IDFVRandom] Original IDFA: %@", originalValue.UUIDString);

    if (gNGIDFA.length > 0) {
        NSUUID *fakeValue = [[NSUUID alloc] initWithUUIDString:gNGIDFA];
        NSLog(@"[IDFVRandom] Fake IDFA: %@", gNGIDFA);
        return fakeValue;
    }

    return originalValue;
}

%end

%ctor {
    @autoreleasepool {
        // 与 JS 加载时生成 NG_IDFV 的行为一致：每次目标进程启动生成一次。
        gNGIDFV = [NSUUID UUID].UUIDString.uppercaseString;
        gNGIDFA = [NSUUID UUID].UUIDString.uppercaseString;
        NSLog(@"[IDFVRandom] Generated NG_IDFV: %@", gNGIDFV);
        NSLog(@"[IDFVRandom] Generated NG_IDFA: %@", gNGIDFA);
    }
}
