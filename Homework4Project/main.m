#import <Foundation/Foundation.h>
#import "BlockParameterEg.h"

int main(int argc, const char * argv[]) {
    @autoreleasepool {
        robotCommand up = ^NSString*(void) {
            NSLog(@"Going up!");
            return @"up";
        }
        robotCommand down = ^NSString*(void) {
            NSLog(@"Going down!");
            return @"down";
        }
        robotCommand right = ^NSString*(void) {
            NSLog(@"Going right!");
            return @"right";
        }
        robotCommand left = ^NSString*(void) {
            NSLog(@"Going left!");
            return @"left";
        }

        Robot *robot = [Robot new];
        NSLog(@"Current x = %i, y = %i", robot.getX, robot.getY);
        [robot robotAction:up];
        NSLog(@"Current x = %i, y = %i", robot.getX, robot.getY);
        [robot robotAction:right];
        [robot robotAction:up];
        NSLog(@"Current x = %i, y = %i", robot.getX, robot.getY);
        [robot robotAction:left];
        [robot robotAction:left];
        [robot robotAction:down];
        NSLog(@"Current x = %i, y = %i", robot.getX, robot.getY);
    }
    return 0;
}