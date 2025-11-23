//
//  WaitUntilDone.m
//  Guided Cal
//
//  Created by Issam Qadan on 12/16/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import "WaitUntilDone.h"

@implementation WaitUntilDone
@synthesize delegate;

-(void)doneNow
{
    [self.delegate notifyDone];
}

-(void)startNow
{
    [self.delegate notifyStart];
}

@end
