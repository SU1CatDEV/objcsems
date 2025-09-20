#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface Robot : NSObject
typedef NSString* (^robotCommand);

@property (nonatomic) int x;
@property (nonatomic) int y;

-(instancetype) initWithCoords:(int)x y:(int)y;

-(void) robotAction (NSString* (^)(void)) commandBlock;

-(int)getX;
-(int)getY;

@end

NS_ASSUME_NONNULL_END