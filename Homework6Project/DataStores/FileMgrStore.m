#import <Foundation/Foundation.h>
#import "FileMgrStore.h"

@implementation FileMgrStore

- (void) storeData {
    NSFileManager *fileManager = [NSFileManager defaultManager];
    NSString *directoryPath = @"/MyStorageTestApp/data";
    BOOL isDir = YES;
    if (![fileManager fileExistsAtPath:directoryPath isDirectory:&isDir]) {
        [fileManager createDirectoryAtPath:directoryPath withIntermediateDirectories:YES attributes:nil error:nil];
    }

    NSString *filePath = [directoryPath stringByAppendingPathComponent:@"test.txt"];
    NSData *data = [@"This is test data - maybe it could be a chat log or some notes! Or even uploaded images if we change the format." dataUsingEncoding:NSUTF8StringEncoding];
    [data writeToFile:filePath atomically:YES];
}

- (id) retrieveData {
    NSFileManager *fileManager = [NSFileManager defaultManager];
    NSString *directoryPath = @"/MyStorageTestApp/data";
    BOOL isDir = YES;
    if (![fileManager fileExistsAtPath:directoryPath isDirectory:&isDir]) {
        NSLog("Data directory does not exist!");
        return "";
    }

    NSString *filePath = [directoryPath stringByAppendingPathComponent:@"test.txt"];
    NSData *fileData = [NSData dataWithContentsOfFile:filePath];
    NSString *fileContent = [[NSString alloc] initWithData:fileData encoding:NSUTF8StringEncoding];
    NSLog(@"%@", fileContent);
    return fileContent;
}

@end