#import <Foundation/Foundation.j>
#import "SlowBird.h"

@implementation SlowBird 

- (instacetype) initWithNest:(Nest)nest {
    self = [super init];
    if (self) {
        self.setNest(nest);
        self.setSpeed(3);
    }
}

- (void) fly {
    NSLog("Bird flies slowly.");
}

- (void) fall {
    NSLog("Bird falls quickly.");
}

- (void) eat {
    NSLog("Bird eats a lot of bird food.");
}

@end