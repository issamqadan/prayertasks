//
//  CountryCodes.m
//  Prayer Tasks
//
//  Created by Issam S Qadan on 10/2/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "CountryCodes.h"

static NSString *const CODES_FILE = @"CountryCodes";

@implementation CountryCodes

@synthesize code, fullName, index;

- (id)init
{
    self = [super init];
    if (self) {
        // Initialization code here.
    }
    
    return self;
}

- (id)initWithCode :(NSString *)icode andWithFullName: (NSString *)fname andWithIndex :(int)idx
{
    self = [super init];
    if (self) 
    {
        // Initialization code here.
        self.code=icode;
        self.fullName = fname;
        self.index = idx;
    }
    
    return self;
}

+(NSString *)documentDirWithFileName:(NSString *)fileName
{
	NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory,NSUserDomainMask, YES);
	NSString *docsDir = [NSString stringWithFormat:@"%@/", [paths objectAtIndex:0]];
	
	NSString *levelsFile = [docsDir stringByAppendingString:fileName];
	
	return levelsFile;
}

+(NSMutableArray *)getCountryCodes
{
    //NSString *pathname = [CountryCodes documentDirWithFileName:CODES_FILE];
    
    NSString *pathname = [[NSBundle mainBundle]  pathForResource:CODES_FILE 
                                                ofType:@"csv" 
                                           inDirectory:@"/"];
    
    NSFileManager *fm = [NSFileManager defaultManager];
    
    if ([fm fileExistsAtPath:pathname])
    {
        NSLog(@"Hey dude, I am here! %@", pathname);
        
    }
    else
    {
        NSLog(@"Here is the file bath = %@", pathname);
    }
	
	NSArray *array = [[NSString stringWithContentsOfFile:pathname 
                                                encoding:NSASCIIStringEncoding 
                                                   error:nil] 
                             componentsSeparatedByString:@"\r"];
	
	NSMutableArray *codes = [[NSMutableArray alloc] 
									  initWithCapacity:[array count]];
    
    //NSMutableArray *codes = [[[NSMutableArray alloc] init] autorelease];
    for (NSString *str in array)
    {
        NSArray *line = [str componentsSeparatedByString:@","];
        CountryCodes *cc = [[CountryCodes alloc] initWithCode:[line objectAtIndex:0] andWithFullName:[line objectAtIndex:1] andWithIndex:[[line objectAtIndex:2] intValue]];
        
        [codes addObject:cc];
        [cc release];
    }
    return codes;

}

@end
