//
//  CountryCodes.h
//  Prayer Tasks
//
//  Created by Issam S Qadan on 10/2/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

//ad,Andorra,2

#import <Foundation/Foundation.h>

@interface CountryCodes : NSObject
{
    NSString *code;
    NSString *fullName;
    int index;
}

@property (retain, nonatomic) NSString *code;
@property (retain, nonatomic) NSString *fullName;
@property (assign) int index;

+(NSMutableArray *)getCountryCodes;
+(NSString *)documentDirWithFileName:(NSString *)fileName;

@end
