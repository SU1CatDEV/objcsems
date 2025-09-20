#import <Foundation/Foundation.h>
#import "MRCExample.h"

@implementation MRCExample

- (void) setObject1:(id)newObject1 {
    if (object1 != newObject1) {
        id *oldObject = object1;
        object1 = [newObject1 retain];
        [oldObject release];
    }
}
- (id) getObject1 {
    return object1;
}

- (void) setObject2:(id)newObject2 {
    object2 = newObject2;
}
- (id) getObject2 {
    return object2;
}

- (void) setArray:(NSMutableArray)newArray {
    NSMutableArray *oldArray = array;
    array = [newArray copy];
    [oldArray release];
}
- (NSMutableArray) getArray {
    return array;
}

- (void) setNumber:(NSNumber)newNumber {
    @synchronized(self) {
        if (newNumber != number) {
            [number release];
            number = [newNumber retain];
        }
    }
}
- (NSNumber) getNumber {
    @synchronized(self) {
        NSNumber *tempNumber = [number retain];
    }
    return [tempNumber autorelease];
}

- (void) setBalance:(NSUInteger)newBalance {
    @synchronized(self) {
        balance = newBalance;
    }
}
- (NSUInteger) getBalance {
    @synchronized(self) {
        NSUInteger *tempBalance = balance;
    }
    return tempBalance;
}

@end