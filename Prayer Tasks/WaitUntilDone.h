//
//  WaitUntilDone.h
//  Guided Cal
//
//  Created by Issam Qadan on 12/16/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import <Foundation/Foundation.h>

@protocol waitUntilDoneDelegate;

@interface WaitUntilDone : NSObject
{
        
@private
    id<waitUntilDoneDelegate> delegate;

}

@property (assign, nonatomic)  id<waitUntilDoneDelegate> delegate;

-(void)doneNow;
-(void)startNow;

@end

@protocol waitUntilDoneDelegate
-(void)notifyStart;
-(void)notifyDone;
@end