#import <Foundation/Foundation.h>
#import "Figure.h"

NS_ASSUME_NONNULL_BEGIN

@interface Triangle : Figure {
    @private CGFloat base;
    @private CGFloat height;
}

-(instancetype)initWithBase:(CGFloat)base;
-(instancetype)initWithBaseHeight:(CGFloat)base height:(CGFloat)height;
-(instancetype)initWithBaseAndPosition:(CGFloat)base x:(NSInteger)x y:(NSInteger)y;
-(instancetype)initWithBaseHeightAndPosition:(CGFloat)base height:(CGFloat)height x:(NSInteger)x y:(NSInteger)y;

-(void)setBase:(CGFloat)base;
-(CGFloat)getBase;

-(void)setHeight:(CGFloat)height;
-(CGFloat)getHeight;

-(CGFloat)getArea;

@end

NS_ASSUME_NONNULL_END