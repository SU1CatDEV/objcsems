#import <Foundation/Foundation.h>
#import "StoreRetrieveProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface KeyChainSecretStore : NSObject <StoreRetrieveProtocol>

- (NSMutableDictionary*) prepareDict:(NSString *) key;

@end

NS_ASSUME_NONNULL_END