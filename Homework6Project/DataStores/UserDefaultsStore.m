#import <Foundation/Foundation.h>
#import "UserDefaultStore.h"

@implementation UserDefaultsStore

- (instancetype) init {
    self = [super init];
    if (self) {
        self.userDefaults = [NSUserDefaults standardUserDefaults];
    }
    return self;
}

- (void) storeData {
    [self.userDefaults setObjects:@"hello" forKey:@"messageDraft"];
    [self.userDefaults setInteger:27, forKey:@"unreadMessages"];
    [self.userDefaults setDouble:1.6 forKey:@"messageCooldown"];
}

- (id) retrieveData {
    NSDictionary* resultDict = @{
        @"message": [self.userDefaults stringForKey:@"messageDraft"],
        @"numUnread": [self.userDefaults integerForKey:@"unreadMessages"],
        @"cooldown": [self.userDefaults doubleForKey:@"messageCooldown"],
    };
    return resultDict;
}

@end