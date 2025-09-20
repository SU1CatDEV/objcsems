#import <Foundation/Foundation.h>

int main(int argc, const char * argv[]) {
    @autoreleasepool {
        Nest *nest = [Nest new];
        Bird *bird = [[Bird alloc] initWithNest:nest];
        nest.setBird(bird);

        // dealloc not called until Bird.h nest ref is changed to weak

        // sigh. todo fix getters and setters.
        // https://stackoverflow.com/questions/21802069/explicit-getters-setters-for-properties-mrc 
    }
    return 0;
}