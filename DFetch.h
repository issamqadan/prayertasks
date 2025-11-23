//
//  DFetch.h
//  Guided Cal
//
//  Created by Issam Qadan on 11/21/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface Dfetch : NSObject 
{
    NSString *libraryPlist;
    NSArray *libraryContent;
}

@property (nonatomic, readonly) NSString *libraryPlist;
@property (nonatomic, readonly) NSArray *libraryContent;

- (id)initWithLibraryName:(NSString *)libraryName;
- (NSDictionary *)libraryItemAtIndex:(int)index;
- (int)libraryCount;

@end
