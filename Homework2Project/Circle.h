#import <Foundation/Foundation.h>
#import "Figure.h"

NS_ASSUME_NONNULL_BEGIN

@interface Circle : Figure {
    @private CGFloat radius;
}

-(instancetype)initWithRadius:(CGFloat)radius;
-(instancetype)initWithRadiusAndPosition:(CGFloat)radius x:(NSInteger)x y:(NSInteger)y;

-(void)setRadius:(CGFloat)radius;
-(CGFloat)getRadius;

-(CGFloat)getCircumference;
-(CGFloat)getArea;

@end

NS_ASSUME_NONNULL_END