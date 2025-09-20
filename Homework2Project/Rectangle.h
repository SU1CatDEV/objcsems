#import <Foundation/Foundation.h>
#import "Figure.h"

NS_ASSUME_NONNULL_BEGIN

@interface Rectangle : Figure {
    @private CGFloat width;
    @private CGFloat height;
}

-(instancetype)initWithSideLength:(CGFloat)sideLength;
-(instancetype)initWithWidthHeight:(CGFloat)width height:(CGFloat)height;
-(instancetype)initWithSideLengthAndPosition:(CGFloat)sideLength x:(NSInteger)x y:(NSInteger)y;
-(instancetype)initWithWidthHeightAndPosition:(CGFloat)width height:(CGFloat)height x:(NSInteger)x y:(NSInteger)y;

-(void)setWidth:(CGFloat)width;
-(CGFloat)getWidth;

-(void)setHeight:(CGFloat)height;
-(CGFloat)getHeight;

-(CGFloat)getArea;
-(bool)isSquare;

@end

NS_ASSUME_NONNULL_END