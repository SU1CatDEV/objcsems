#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@protocol StoreRetrieveProtocol <NSObject>
- (void) storeData;
- (id) retrieveData;
@end

NS_ASSUME_NONNULL_END