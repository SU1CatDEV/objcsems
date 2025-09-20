#import <Foundation/Foundation.h>
#import "KeyChainSecretStore.h"

@implementation KeyChainSecretStore

- (NSMutableDictionary*) prepareDict:(NSString *) key
{
    NSMutableDictionary *dict = [[NSMutableDictionary alloc] init];
    [dict setObject:(__bridge id)kSecClassGenericPassword forKey:(__bridge id)kSecClass];
    NSData *encodedKey = [key dataUsingEncoding:NSUTF8StringEncoding];
    [dict setObject:encodedKey forKey:(__bridge id)kSecAttrGeneric];
    [dict setObject:encodedKey forKey:(__bridge id)kSecAttrAccount];
    [dict setObject:service forKey:(__bridge id)kSecAttrService];
    [dict setObject:(__bridge id)kSecAttrAccessibleAlwaysThisDeviceOnly forKey:(__bridge id)kSecAttrAccessible];
    if (group != nil) {
        [dict setObject:group forKey:(__bridge id)kSecAttrAccessGroup];
    }
    return dict;
}

- (void) storeData {
    NSData *data = [@"SUPER_s3cret_value!!" dataUsingEncoding:NSUTF8StringEncoding]; 
    NSMutableDictionary *dict = [self prepareDict:@"secretKey"];
    [dict setObject:data forKey:(__bridge id)kSecValueData];
    OSStatus status = SecItemAdd((__bridge CFDictionaryRef)dict, NULL);
    if(errSecSuccess != status) {
        NSLog(@"Error with key %@!: %@",key,status);
    }
    return (errSecSuccess == status);
}

- (id) retrieveData {
    NSMutableDictionary *dict = [self prepareDict:@"secretKey"];
    [dict setObject:(__bridge id)kSecMatchLimitOne forKey:(__bridge id)kSecMatchLimit];
    [dict setObject:(id)kCFBooleanTrue forKey:(__bridge id)kSecReturnData];
    CFTypeRef result = NULL;
    OSStatus status = SecItemCopyMatching((__bridge CFDictionaryRef)dict,&result);
    if( status != errSecSuccess) {
        NSLog(@"Unable to fetch item for key %@ with error:%ld",key,status);
        return nil;
    }
    return (__bridge NSData *)result;
}

@end