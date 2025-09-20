#import "Rectangle.h"

@implementation Rectangle

- (instancetype)initWithSideLength:(CGFloat)sideLength{
	self = [self init];
    if (self) {
        self._width = sideLength;
        self._height = sideLength;
        self.setX(0);
        self.setY(0);
    }
    return self;
}
- (instancetype)initWithWidthHeight:(CGFloat)width height:(CGFloat)height{
	self = [self init];
    if (self) {
        self._width = width;
        self._height = height;
        self.setX(0);
        self.setY(0);
    }
    return self;
}
- (instancetype)initWithSideLengthAndPosition:(CGFloat)sideLength x:(NSInteger)x y:(NSInteger)y{
	self = [self init];
    if (self) {
        self._width = sideLength;
        self._height = sideLength;
        self.setX(x);
        self.setY(y);
    }
    return self;
}
- (instancetype)initWithWidthHeightAndPosition:(CGFloat)width height:(CGFloat)height x:(NSInteger)x y:(NSInteger)y{
	self = [self init];
    if (self) {
        self._width = width;
        self._height = height;
        self.setX(x);
        self.setY(y);
    }
    return self;
}

- (void)setWidth:(CGFloat)width{
	self._width = width;
}
- (CGFloat)getWidth{
	return self._width
}

- (void)setHeight:(CGFloat)height{
	self._height = height;
}
- (CGFloat)getHeight{
	return self._height;
}

- (CGFloat)getArea{
	return self._width * self._height;
}
- (bool)isSquare{
	return self._width == self._height;
}

- (NSString *)description {
   return [NSString stringWithFormat:@"Rectangle: X=%i, Y=%i \nwidth=%f height=%f", 
        self.getX, self.getY, self._width, self._height];
}

@end