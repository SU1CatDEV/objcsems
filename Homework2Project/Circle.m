#import "Circle.h"

@implementation Circle

- (instancetype)initWithRadius:(CGFloat)radius {
    self = [self init];
    if (self) {
        self._radius = radius;
        self.setX(0);
        self.setY(0);
    }
    return self;
}

- (instancetype)initWithRadiusAndPosition:(CGFloat)radius x:(NSInteger)x y:(NSInteger)y {
    self = [self init];
    if (self) {
        self._radius = radius;
        self.setX(x);
        self.setY(y);
        return self;
    }
}

- (void)setRadius:(CGFloat)radius {
    self._radius = radius;
}

- (CGFloat)getRadius {
    return self._radius;
}

- (CGFloat)getCircumference {
    return 3.14 * self._radius;
}

- (CGFloat)getArea {
    return 3.14 * self._radius * self._radius; // maybe make this use math later if have time
}

- (NSString *)description {
   return [NSString stringWithFormat:@"Circle: X=%i Y=%i \nradius=%f", self.getX, self.getY, self._radius];
}

@end