// Shook calls MSHookMessageEx, which normally comes with a jailbreak.
// This is a small stand-in built on Apple's own Objective-C runtime, so it works without one.
#import <Foundation/Foundation.h>
#import <objc/runtime.h>
void MSHookMessageEx(Class _Nonnull cls, SEL _Nonnull sel, IMP _Nonnull hook, IMP _Nullable * _Nullable old);
