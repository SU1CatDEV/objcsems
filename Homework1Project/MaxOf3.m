#import <Foundation/Foundation.h>

int main(int argc, const char* argv[]) {
    int n1, n2, n3;

    NSLog("Enter first number: ");
    scanf("%d", &n1);
    NSLog("Enter second number: ");
    scanf("%d", &n2);
    NSLog("Enter third number: ");
    scanf("%d", &n3);

    if (n1 > n2) {
        if (n1 > n3) {
            NSLog("Maximum number: %i", n1);
        } else {
            NSLog("Maximum number: %i", n3);
        }
    } else {
        if (n2 > n3) {
            NSLog("Maximum number: %i", n2);
        } else {
            NSLog("Maximum number: %i", n3);
        }
    }
}