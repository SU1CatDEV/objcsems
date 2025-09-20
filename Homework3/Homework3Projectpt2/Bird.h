#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@class Nest;

@interface Bird : NSObject

@property (nonatomic, strong) Nest *nest;
// @property (nonatomic, weak) Nest *nest;

@property (nonatomic) NSInteger speed;

-(instancetype) initWithNest:(Nest)nest;

-(NSInteger) getNestRetainCount;

-(void)fly;
-(void)fall;
-(void)eat;

-(void)setSpeed:(NSInteger)speed;
-(NSInteger)getSpeed;

-(void)setNest:(Nest)nest;
-(Nest)getNest;

@end

NS_ASSUME_NONNULL_END