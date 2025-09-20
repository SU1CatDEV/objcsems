#import <Foundation/Foundation.h>

int main(int argc, const char * argv[]) {

    Nest *nest = [Nest new];
    Bird *bird = [[Bird alloc] initWithNest:nest];
    [bird retain];
    nest.setBird(bird);

    NSLog("Current retains on bird: %i", [bird retainCount]); // should be 3

    [bird release];

    NSLog("Current retains on bird: %i", [bird retainCount]); // should be 2
    NSLog("Current retains on nest: %i", [nest retainCount]); // should be 2

    [bird release]; // what we would normally do to clean up
    [nest release]; // if there wasnt a retain cycle this would be deallocated now

    NSLog("Current retains on bird: %i", [bird retainCount]); // should be 1
    NSLog("Current retains on nest: %i", [nest retainCount]); // should be 1 - retain cycle!

    // to fix retain cycle, switch retain in Bird.h to assign (weak ref)

    return 0;
}