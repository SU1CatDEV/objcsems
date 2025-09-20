#import <UIKit/UIKit.h>
#import "Loader.h"

@interface FormController : UIViewController
@property (weak, nonatomic) IBOutlet UITextField *field1;
@property (weak, nonatomic) IBOutlet UITextField *field2;
@property (weak, nonatomic) IBOutlet UITextView *resultView;

- (IBAction)startPostRequest:(UIButton *)sender;
- (IBAction)showNextPage:(UIButton *)sender;

@property (nonatomic) Loader* loader;
@end