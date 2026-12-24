#import <Foundation/Foundation.h>
#import "control_api.h"

// Runtime discovery only. No game methods are hooked until exact IL2CPP
// signatures, object ownership and ARM64 calling conventions are verified.
// This intentionally fails closed rather than calling guessed function pointers.
static bool gRuntimeReady = false;
static bool gNoClip = false;
static bool gAutoPowerups = false;
static bool gSpeedHack = false;
static float gSpeedMultiplier = 1.0f;

extern "C" bool FR3RuntimeReady(void) { return gRuntimeReady; }
extern "C" void FR3SetNoClip(bool enabled) { gNoClip = enabled; NSLog(@"[FR3] NoClip requested=%d (hook not verified)", enabled); }
extern "C" void FR3SetSpeedHack(bool enabled, float multiplier) {
 gSpeedHack = enabled; gSpeedMultiplier = multiplier < 1.0f ? 1.0f : (multiplier > 5.0f ? 5.0f : multiplier);
 NSLog(@"[FR3] Speed requested=%d multiplier=%.2f (hook not verified)", enabled, gSpeedMultiplier);
}
extern "C" void FR3SetAutoPowerups(bool enabled) { gAutoPowerups = enabled; NSLog(@"[FR3] AutoPowerups requested=%d (hook not verified)", enabled); }
__attribute__((constructor)) static void FR3RuntimeInit(void) { @autoreleasepool { NSLog(@"[FR3] adapter loaded; game hooks disabled pending signature verification"); } }
