#import <Foundation/Foundation.h>
#import "math.h"

// 1. Решить квадратные уравнения:
// x^2 – 8x + 12 = 0,
// 12x^2 – 4x + 2 = 0,
// x^2 – 100x - 2 = 0
// (заменять константы в коде).

// 2. Создать программу, которая находит большее число среди 3-х чисел.

void solveQuadratic(int a, int b, int c) {
    CGFloat descrim = b * b - 4 * a * c;
    if (d < 0) {
        NSLog(@"Descrimenant %f less than 0, no real solutions!", d);
        return;
    }

    CGFloat descrimsqrt = powf(descrim, 0.5);

    CGFloat x1 = (- (CGFloat) b - descrimsqrt) / ((CGFloat) 2*a);
    CGFloat x2 = (- (CGFloat) b + descrimsqrt) / ((CGFloat) 2*a);

    NSLog(@"Solutions: x_1 = %f, x_2 = %f", x1, x2);
}

int main(int argc, const char* argv[]) {
    int a, b, c;

    NSLog("Enter x^2 coefficient: ");
    scanf("%d", &a);
    NSLog("Enter x coefficient: ");
    scanf("%d", &b);
    NSLog("Enter constant coefficient: ");
    scanf("%d", &c);

    solveQuadratic(a, b, c);
}