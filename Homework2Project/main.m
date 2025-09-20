#import <Foundation/Foundation.h>
#import "Circle.h"
#import "Rectangle.h"
#import "Triangle.h"

int main(int argc, const char * argv[]) {
    @autoreleasepool {
        Rectangle *rect1 = [[Rectangle alloc] initWithWidthHeight:20 height:10];
        Rectangle *rect2 = [[Rectangle alloc] initWithSideLengthAndPosition:12 x:5 y:9];
        Circle *circ = [[Circle alloc] initWithRadiusAndPosition:5 x:1 y:3];
        Triangle *trig = [[Triangle alloc] initWithBaseAndPosition:15 x:-4 y:-6];

        NSMutableArray *nFigureArray = [[NSMutableArray alloc] init];

        [nFigureArray addObject:rect1];
        [nFigureArray addObject:rect2];
        [nFigureArray addObject:circ];
        [nFigureArray addObject:trig];

        for (int i = 0; i < [nFigureArray count]; i++) {
            NSLog(@"Figure %i: %@", i, [nFigureArray objectAtIndex:i]);
        }
    }
    return 0;
}