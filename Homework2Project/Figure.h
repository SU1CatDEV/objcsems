#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface Figure : NSObject {
    @private NSInteger x; // расположение на координатной плане
    @private NSInteger y;
}

// без инициализаторов, тк инициализировать абстрактный класс нельзя
-(void)setX:(NSInteger)x;
-(NSInteger)getX;

-(void)setY:(NSInteger)y;
-(NSInteger)getY;

@end

NS_ASSUME_NONNULL_END