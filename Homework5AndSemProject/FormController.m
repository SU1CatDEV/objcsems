#import "FormController.h"

@interface FormController ()

@end

@implementation FormController 

- (void) viewDidLoad {
    [super viewDidLoad];
    self.navigationItem.title = @"Post Request";
    self.loader = [Loader new];
    [self performLoadingPostRequest];
}

- (IBAction)showNextPage:(UIButton *)sender {
    [self performSegue:"get_page" sender:nil];
}

// add iboutlets for fucks sake
// also actually fix the storyboard. add buttons to change pages (done)

- (IBAction)startPostRequest:(UIButton *)sender {
    [self performLoadingPostRequest];
}

- (void)performLoadingPostRequest {
    [self.loader 
        performPostRequest:@"https://postman-echo.com/post" 
        arguments:@{@"arg1": @"val1", @"arg2": @"val2"} 
        data:@{@"key1": field1.text, @"key2": field2.text}
        handlerBlock:^(NSDictionary * dict, NSError * error) {
            dispatch_async(dispatch_get_main_queue(), ^{
                if (error) {
                    self.resultView.text = error;
                    NSLog(@"%@", error);
                    return;
                }
                self.resultView.text = dict;
                NSLog(@"%@", dict);
            });
        }];
}

- (void) dealloc {
    NSLog("Removed form controller!");
}

@end