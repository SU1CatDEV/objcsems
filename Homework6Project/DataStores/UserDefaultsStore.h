#import <Foundation/Foundation.h>
#import "StoreRetrieveProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface UserDefaultsStore : NSObject <StoreRetrieveProtocol>

@property (nonatomic) NSUserDefaults* userDefaults;

@end

NS_ASSUME_NONNULL_END