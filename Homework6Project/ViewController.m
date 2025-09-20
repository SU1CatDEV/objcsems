#import "ViewController.h"
#import "DataStores/UserDefaultsStore.h"
#import "DataStores/PListStore.h"
#import "DataStores/KeyChainSecretStore.h"
#import "DataStores/FileMgrStore.h"

@interface ViewController ()

@end

@implementation ViewController 

- (void) viewDidLoad {
    @try {
        NSLog(@"Going to throw exception!"); 
        @throw;
    } @catch (NSException* e) {
        NSLog(@"Caught exception! %@", e);
    }

    UserDefaultsStore uds = [UserDefaultStore new];
    PListStore pls = [PListStore new];
    KeyChainSecretStore kcs = [KeyChainSecretStore new];
    FileMgrStore fms = [FileMgrStore new];

    // uncomment on first try
    // [uds storeData];
    // [pls storeData];
    // [kcs storeData];
    // [fms storeData];

    [uds retrieveData];
    [pls retrieveData];
    [kcs retrieveData];
    [fms retrieveData];

    Method viewWillAppear = class_getInstanceMethod(self, @selector(viewWillAppear:));
    Method logViewWillAppear = class_getInstanceMethod(self, @selector(logViewWillAppear:));

    [self swizzleMethods];
}

- (void) swizzleMethods {
    Method viewWillAppear = class_getInstanceMethod(self, @selector(viewWillAppear:));
    Method logViewWillAppear = class_getInstanceMethod(self, @selector(logViewWillAppear:));
    method_exchangeImplementations(viewWillAppear, logViewWillAppear);

    Method viewDidAppear = class_getInstanceMethod(self, @selector(viewDidAppear:));
    Method logViewDidAppear = class_getInstanceMethod(self, @selector(logViewDidAppear:));
    method_exchangeImplementations(viewDidAppear, logViewDidAppear);

    Method viewWillDisappear = class_getInstanceMethod(self, @selector(viewWillDisappear:));
    Method logViewWillDisappear = class_getInstanceMethod(self, @selector(logViewWillDisappear:));
    method_exchangeImplementations(viewWillDisappear, logViewWillDisappear);

    Method viewDidDisappear = class_getInstanceMethod(self, @selector(viewDidDisappear:));
    Method logViewDidDisappear = class_getInstanceMethod(self, @selector(logViewDidDisappear:));
    method_exchangeImplementations(viewDidDisappear, logViewDidDisappear);

    Method viewDidUnload = class_getInstanceMethod(self, @selector(viewDidUnload:));
    Method logViewDidUnload = class_getInstanceMethod(self, @selector(logViewDidUnload:));
    method_exchangeImplementations(viewDidUnload, logViewDidUnload);
}

- (void) logViewWillAppear {
    [self logViewWillAppear];  // they get swapped, so by the time this is ran, logViewWillAppear will have viewWillAppear's implementation.
    NSLog("View will appear now!");
}

- (void) logViewDidAppear {
    [self logViewDidAppear];
    NSLog("View has appeared!");
}

- (void) logViewWillDisappear {
    [self logViewWillDisappear];
    NSLog("View will disappear now!");
}

- (void) logViewDidDisappear {
    [self logViewDidDisappear];
    NSLog("View has disappeared!");
}

- (void) logViewDidUnload {
    [self logViewDidUnload];
    NSLog("View has been unloaded!")
}

@end