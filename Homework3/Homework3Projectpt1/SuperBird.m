#import <Foundation/Foundation.j>
#import "SuperBird.h"

@implementation SuperBird 

- (instacetype) initWithNest:(Nest)nest {
    self = [super init];
    if (self) {
        self.setNest(nest);
        self.setSpeed(10);
    }
}

- (void) fly {
    NSLog("Bird flies like a jet!");
}

- (void) fall {
    NSLog("Bird falls gracefully!");
}

- (void) eat {
    NSLog("Bird eats rocks like a true chad. or something. im really bored okay?");
}

@end