#import <UIKit/UIKit.h>
#import "Loader.h"

@interface ViewController : UIViewController

@property (nonatomic) Loader* loader;

-(void) swizzleMethods;
-(void) logViewWillAppear;
-(void) logViewDidAppear;
-(void) logViewWillDisappear;
-(void) logViewDidDisappear;
-(void) logViewDidUnload;

@end