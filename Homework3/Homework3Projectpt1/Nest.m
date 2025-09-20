#import "Nest.h"
#import "Bird.h"

@implementation Nest

- (instancetype) initWithBird:(Bird)bird {
    self._bird = bird;
    [_bird retain];
    return self;
}

- (Bird) getBird {
    return _bird;
}

- (void) setBird:(Bird)bird {
    Nest *oldBird = _bird; // todo this might be a problem. Might. i dunno 

    _bird = [bird retain];

    [_oldBird release];
}

- (void) dealloc {
    [_bird release];
    [super dealloc];
}

@end