#import <UIKit/UIKit.h>
#import "Loader.h"

@interface ViewController : UIViewController
@property (weak, nonatomic) IBOutlet UITextView *textView;

- (IBAction)startGetRequest:(UIButton *)sender;
- (IBAction)showNextPage:(UIButton *)sender;

@property (nonatomic) Loader* loader;
@end