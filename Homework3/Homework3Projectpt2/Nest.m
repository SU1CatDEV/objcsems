#import "Nest.h"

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
    self._bird = bird;
}

- (void) dealloc {
    NSLog("Deallocating nest!");
    [_bird release];
    [super dealloc];
}

@end