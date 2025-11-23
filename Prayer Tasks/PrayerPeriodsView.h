//
//  PrayerPeriodsView.h
//  Prayer Tasks
//
//  Created by Issam Qadan on 10/17/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface PrayerPeriodsView : UIView
{
    CGContextRef _c;
    float _yLocation;
}

@property (assign) float _yLoaction;

-(void)drawPrayerLine:(float)yLocation;

@end
