#import <Foundation/Foundation.h>
#import "Bird.h"

NS_ASSUME_NONNULL_BEGIN

@interface Nest : NSObject

@property (nonatomic, retain) Bird *bird;
@property (nonatomic) NSInteger area;
@property (nonatomic) NSInteger occupancy;

-(instancetype) initWithBird:(Bird)bird;

-(Bird)getBird;
-(void)setBird:(Bird)bird;

@end

NS_ASSUME_NONNULL_END