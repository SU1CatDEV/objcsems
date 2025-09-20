#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@class Nest;

// Using forward declaration means you don't need the #import, which makes the code prettier (particularly once you start collecting quite a few classes, each of which would need an `#import where it's used),
// thank you stackoverflow

@interface Bird : NSObject

@property (nonatomic, retain) Nest *nest;
// @property (nonatomic, assign) Nest *nest; // retain cycle! solve by making this an "assign" or by removing

@property (nonatomic) NSInteger speed;

-(instancetype) initWithNest:(Nest)nest;

-(void)fly;
-(void)fall;
-(void)eat;

-(void)setSpeed:(NSInteger)speed;
-(NSInteger)getSpeed;

-(void)setNest:(Nest)nest;
-(Nest)getNest;

@end

NS_ASSUME_NONNULL_END