//
//  UIView+FixedAPI.m
//  Prayer Tasks
//
//  Created by Issam Qadan on 10/19/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import "UIView+FixedAPI.h"

@implementation UIView (FixedApi)

- (UIViewController *)viewController;
{
    id nextResponder = [self nextResponder];
    if ([nextResponder isKindOfClass:[UIViewController class]]) 
    {
        return nextResponder;
    } 
    else 
    {
        return nil;
    }
}
@end
