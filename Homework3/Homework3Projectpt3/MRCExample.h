#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MRCExample : NSObject

// id is like a void* pointer but it has to be a link type
@property (nonatomic, retain) id object1; // i think retain means it automatically calls [object1 retain]?
// because like otherwise what does this mean
// oh its assign. its a weak link. right?
@property (nonatomic) id object2;
// copy means it shouldnt store a pointer on assign
@property (nonatomic,copy) NSMutableArray *array;
// we werent taught any of this?????
@property (atomic,retain) NSNumber *number;
// im going to sleep. bye
@property NSUInteger balance; // i think this is just normal. nope its atomic LEAVE ME ALONE

// stackoverflow spare me
- (void) setObject1:(id)newObject1;
- (id) getObject1;

- (void) setObject2:(id)newObject2;
- (id) getObject2;

- (void) setArray:(NSMutableArray)newArray;
- (NSMutableArray) getArray;

- (void) setNumber:(NSNumber)newNumber;
- (NSNumber) getNumber;

- (void) setBalance:(NSUInteger)newBalance;
- (NSUInteger) getBalance;

@end

NS_ASSUME_NONNULL_END