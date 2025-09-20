#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface Loader: NSObject

@property (nonatomic) NSURLSession* session;

-(void) performGetRequest:(NSString*)stringUrl arguments:(NSDictionary*)arguments handlerBlock:(void(^) (NSDictionary*, NSError*))handlerBlock;
-(void) performPostRequest:(NSString*)stringUrl arguments:(NSDictionary*)arguments handlerBlock:(void(^) (NSDictionary*, NSError*))handlerBlock;

-(NSDictionary*) parseJSONData:(NSData*)data error:(NSError**)error;
-(NSData*) dataWithJSON:(NSDictionary*)jsonDict error:(NSError**)error;

@end

NS_ASSUME_NONNULL_END