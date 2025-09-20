#import "Loader.h"

@implementation Loader

-(NSURLSession) session {
    if (!_session) {
        NSURLSessionConfiguration* config = [NSURLSessionConfiguration defaultSessionConfiguration];
        config.HTTPAdditionalHeaders = @{
            @"Content-Type": @"application/json",
            @"Accept": @"application/json",
            @"user-agent": @"IPhone 15 Pro"
        };
        _session = [NSURLSession sessionWithConfiguration: config];
    }
    return _session;
}

-(void) performGetRequest:(NSString*)stringUrl arguments:(NSDictionary*)arguments handlerBlock:(void(^) (NSDictionary*, NSError*))handlerBlock {
    NSURLComponents* urlComponents = [NSURLComponents componentsWithString:stringUrl];
    if (arguments) {
        NSMutableArray<NSURLQueryItem*>* queryItems = [NSMutableArray new];
        for (NSString *key in arguments.allKeys) {
            [queryItems addObject:[NSURLQueryItem queryItemWithName:key value:arguments[key]]];
        }
        urlComponents.queryItems = [queryItems copy];
    }
    NSURL* url = urlComponents.URL; 
    NSURLSessionDataTask* dataTask = [self.session dataTaskWithUrl:url completionHandler:^(NSData * _Nullable data, 
    NSURLResponse * _Nullable response, NSError * _Nullable error) {
        if (error) {
            handlerBlock(nil, error);
            return;
        }
        NSError* parsingError;
        NSDictionary* dict = [self parseJSONData:data error:&parsingError];
        if (parsingError) {
            handlerBlock(nil, parsingError);
            return;
        }
        handlerBlock(dict, nil);
    }];
    [dataTask resume];
}

-(void) performPostRequest:(NSString*)stringUrl arguments:(NSDictionary*)arguments data:(NSDictionary*)data handlerBlock:(void(^) (NSDictionary*, NSError*))handlerBlock {
    NSURLComponents* urlComponents = [NSURLComponents componentsWithString:stringUrl];
    if (arguments) {
        NSMutableArray<NSURLQueryItem*>* queryItems = [NSMutableArray new];
        for (NSString *key in arguments.allKeys) {
            [queryItems addObject:[NSURLQueryItem queryItemWithName:key value:arguments[key]]];
        }
        urlComponents.queryItems = [queryItems copy];
    }
    NSURL* url = urlComponents.URL;

    NSMutableURLRequest *request = [NSMutableURLRequest requestWithURL:url
                                        cachePolicy:NSURLRequestUseProtocolCachePolicy
                                        timeoutInterval:60.0];

    request.HTTPMethod = @"POST";

    NSError *encodingError;
    NSData *postData = [self dataWithJSON:data error:&encodingError];

    if (encodingError) {
        handlerBlock(nil, encodingError);
    }

    request.HTTPBody = postData;

    NSURLSessionDataTask *dataTask = [session dataTaskWithRequest:request completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        if (error) {
            handlerBlock(nil, error);
            return;
        }
        NSError* parsingError;
        NSDictionary* dict = [self parseJSONData:data error:&parsingError];
        if (parsingError) {
            handlerBlock(nil, parsingError);
            return;
        }
        handlerBlock(dict, nil);
    }];

    [dataTask resume];

}

-(NSDictionary*) parseJSONData:(NSData*)data error:(NSError**)error {
    return [NSJSONSerialization JSONObjectWithData:data options:kNilOptions error:error];
}

-(NSData*) dataWithJSON:(NSDictionary*)jsonDict error:(NSError**)error {
    return [NSJSONSerialization dataWithJSONObject:jsonDict options:kNilOptions error:error];
}

@end

// Z!3-fKq-3n9-Xd&