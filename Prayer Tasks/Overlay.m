//
//  Overlay.m
//  Guided Calendar
//
//  Created by Issam Qadan on 12/04/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import "Overlay.h"

@implementation Overlay

@synthesize delegate, viewsToRemove, bDissmissNewEventView, bDissmissMenu, bDontTouch, bDissmissPrayerView, caption;

- (void)touchesEnded:(NSSet *)touches withEvent:(UIEvent *)event
{
    [self.caption removeFromSuperview];
    if (bDontTouch) return;
    
    if (bDissmissMenu)
    {
        [self.delegate dismissMenu :self];
    }
    else if (bDissmissPrayerView)
    {
        [self.delegate dismissPrayerView:self];
    }
    else if (bDissmissNewEventView)
    {
        [self.delegate dissmissNewEventView:self];
    }
    else
    {
        [self.delegate dismissMewithOverlayView:self 
                               andViewsToRemove:self.viewsToRemove];
    }
}

-(void)dismissMe
{
     [self.caption removeFromSuperview];
    [self.delegate dismissMewithOverlayView:self 
                           andViewsToRemove:self.viewsToRemove];
    
}
@end
