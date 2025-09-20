#import <Foundation/Foundation.h>
#import "Bird.h"

NS_ASSUME_NONNULL_BEGIN

// Using forward declaration means you don't need the #import, which makes the code prettier (particularly once you start collecting quite a few classes, each of which would need an `#import where it's used),
// thank you stackoverflow

@interface Nest : NSObject

@property (nonatomic, strong) Bird *bird;
@property (nonatomic) NSInteger area;
@property (nonatomic) NSInteger occupancy;

-(instancetype) initWithBird:(Bird)bird;

-(Bird)getBird;
-(void)setBird:(Bird)bird;

@end

NS_ASSUME_NONNULL_END