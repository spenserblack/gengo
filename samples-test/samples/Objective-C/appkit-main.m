#import <Cocoa/Cocoa.h>

#import "delegate.h"
#import "gemini.h"

int main(int argc, const char *argv[]) {
  @autoreleasepool {
    [NSURLProtocol registerClass:GeminiProtocol.class];

    NSApplication *app = [NSApplication sharedApplication];

    [app setActivationPolicy:NSApplicationActivationPolicyRegular];
    [app setDelegate:[[AppDelegate alloc] init]];
    [app run];
  }

  return 0;
}