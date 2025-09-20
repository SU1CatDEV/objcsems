#import "ViewController.h"

@interface ViewController ()

@end

@implementation ViewController 

- (void) viewDidLoad {
    [super viewDidLoad];
    self.navigationItem.title = @"Get request";
    self.loader = [Loader new];
    [self performLoadingGetRequest];
}

- (IBAction)showNextPage:(UIButton *)sender {
    [self performSegue:"post_page" sender:nil];
}

- (IBAction)startGetRequest:(UIButton *)sender {
    [self performLoadingGetRequest];
}

- (void)performLoadingGetRequest {
    [self.loader 
        performGetRequest:@"https://postman-echo.com/get" 
        arguments:@{@"arg1": @"val1", @"arg2": @"val2"} 
        handlerBlock:^(NSDictionary * dict, NSError * error) {
            dispatch_async(dispatch_get_main_queue(), ^{
                if (error) {
                    self.textView.text = error;
                    NSLog(@"%@", error);
                    return;
                }
                self.textView.text = dict;
                NSLog(@"%@", dict);
            });
        }];
}

- (void) dealloc {
    NSLog("Removed view controller!");
}

@end