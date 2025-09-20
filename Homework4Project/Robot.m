#import <Foundation/Foundation.h>
#import "Robot.h"

@implementation Robot

-(instancetype) init{
    self = [super init];
    if (self) {
        self._x = 0;
        self._y = 0;
    }
    return self;
}

-(instancetype) initWithCoords:(int)x y:(int)y {
    self = [super init];
    if (self) {
        self._x = x;
        self._y = y;
    }
    return self;
}

-(void) robotAction (NSString* (^)(void)) commandBlock {
    NSString *commandName = commandBlock();
    switch (commandName) {
        case @"up": self._y += 1;
        break;
        case @"down": self._y -= 1;
        break;
        case @"right": self._x += 1;
        break;
        case @"left": self._x -= 1;
        break;
    }
}

-(int) getX {
    return self._x;
}

-(int) getY {
    return self._y;
}

@end
