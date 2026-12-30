#import "hooking.h"

void MSHookMessageEx(Class cls, SEL sel, IMP hook, IMP *old) {
    Method m = class_getInstanceMethod(cls, sel);
    if (!m) { NSLog(@"no method %@ on %@", NSStringFromSelector(sel), cls); return; }
    if (old) *old = method_getImplementation(m);
    // If cls only inherits the method, add ours to cls so the parent class stays normal.
    if (!class_addMethod(cls, sel, hook, method_getTypeEncoding(m))) method_setImplementation(m, hook);
}

// iOS runs this as soon as the dylib is loaded, before the app starts.
extern void tweak_start(void);
__attribute__((constructor)) static void begin(void) { tweak_start(); }
