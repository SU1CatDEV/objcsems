#import "Triangle.h"

@implementation Triangle

- (instancetype)initWithBase:(CGFloat)base{
	self = [self init];
    if (self) {
        self._base = base;
        self._height = base;
        self.setX(0);
        self.setY(0);
    }
    return self;
}
- (instancetype)initWithBaseHeight:(CGFloat)base height:(CGFloat)height{
	self = [self init];
    if (self) {
        self._base = base;
        self._height = height;
        self.setX(0);
        self.setY(0);
    }
    return self;
}
- (instancetype)initWithBaseAndPosition:(CGFloat)base x:(NSInteger)x y:(NSInteger)y{
	self = [self init];
    if (self) {
        self._base = base;
        self.setX(x);
        self.setY(y);
    }
    return self;
}
- (instancetype)initWithBaseHeightAndPosition:(CGFloat)base height:(CGFloat)height x:(NSInteger)x y:(NSInteger)y{
	self = [self init];
    if (self) {
        self._base = base;
        self._height = height;
        self.setX(x);
        self.setY(y);
    }
    return self;
}

- (void)setBase:(CGFloat)base{
	self._base = base;
}
- (CGFloat)getBase{
	return self._base;
}

- (void)setHeight:(CGFloat)height{
	self._height = height;
}
- (CGFloat)getHeight{
	return self._height;
}

- (CGFloat)getArea{
	return 0.5 * self.base * self.height;
}

- (NSString *)description {
   return [NSString stringWithFormat:@"Rectangle: X=%i, Y=%i \nbase=%f height=%f", 
        self.getX, self.getY, self._base, self._height];
}

@end