#import <Foundation/Foundation.h>
#import "Bird.h"
#import "Nest.h"

@implementation Bird 

- (instacetype) initWithNest:(Nest)nest {
    self = [super init];
    if (self) {
        self._nest = nest;
        [_nest retain];
        self._speed = 5;
    }
}

- (void) fly {
    NSLog("Bird flies at a normal speed.");
}

- (void) fall {
    NSLog("Bird falls.");
}

- (void) eat {
    NSLog("Bird eats normal bird food.");
}

- (void) setSpeed:(NSInteger)speed {
    self._speed = speed;
}

- (NSInteger) getSpeed {
    return self._speed;
}

- (void) setNest:(Nest)nest {
    Nest *oldNest = _nest;

    _nest = [nest retain];

    [_oldNest release];
}

- (Nest) getNest {
    return self._nest;
}

- (void) dealloc {
    [_nest release];
    [super dealloc];
}

@end