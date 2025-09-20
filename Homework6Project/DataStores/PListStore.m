#import <Foundation/Foundation.h>
#import "PListStore.h"

@implementation PListStore

- (void) storeData {
    NSString *path = [[NSBundle mainBundle] pathForResource:@"Data" ofType:@"plist"];

    NSTimeInterval reminder = 780969600;
    NSDictionary* resultDict = @{
        @"theme": @"LightTheme",
        @"showOnlineStatus": @"On",
        @"birthdayReminder": [[NSDate alloc] initWithTimeIntervalSinceReferenceDate:reminder],
    };

    NSData *xmlData;
    NSString *error;

    xmlData = [NSPropertyListSerialization dataFromPropertyList:resultDict
                                       format:NSPropertyListXMLFormat_v1_0
                                       errorDescription:&error];
    
    if (xmlData) {
        [xmlData writeToFile:path atomically:YES];
    } else {
        NSLog(@"Error!: %@", error);
    }
}

- (id) retrieveData {
    NSString *path = [[NSBundle mainBundle] pathForResource:@"Data" ofType:@"plist"];
    NSData *plistData = [NSData dataWithContentsOfFile:path];
    NSString *error;
    NSDictionary* plist;
    
    plist = [NSPropertyListSerialization propertyListFromData:plistData
                                    mutabilityOption:NSPropertyListImmutable
                                    format:NSPropertyListXMLFormat_v1_0
                                    errorDescription:&error];
    if(!plist){
        NSLog(error);
        [error release];
    }

    return plist;
}

@end