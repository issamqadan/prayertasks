//
//  PrayerPeriodsView.m
//  Prayer Tasks
//
//  Created by Issam Qadan on 10/17/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import "PrayerPeriodsView.h"
#import "PrayerPeriodsViewController.h"

@implementation PrayerPeriodsView

@synthesize  _yLoaction;

- (id)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) 
    {
        //PrayerPeriodsView *vc = (PrayerPeriodsView *)[self viewController];
        //[vc go];
        // Initialization code
    }
    
    return self;
}


/*
// Only override drawRect: if you perform custom drawing.
// An empty implementation adversely affects performance during animation.
- (void)drawRect:(CGRect)rect
{
    // Drawing code
}
*/


- (void)touchesBegan:(NSSet *)touches withEvent:(UIEvent *)event 
{
    

}

- (void)touchesMoved:(NSSet *)touches withEvent:(UIEvent *)event 
{

}

- (void)touchesEnded:(NSSet *)touches withEvent:(UIEvent *)event 
{
    
}

-(void)drawPrayerLine:(float)yLocation
{
    /*
    CGContextRef c = UIGraphicsGetCurrentContext();
    
    CGFloat red[4] = {1.0f, 0.0f, 0.0f, 1.0f};
    CGContextSetStrokeColor(c, red);
    CGContextBeginPath(c);
    CGContextMoveToPoint(c, 5.0f, 5.0f);
    CGContextAddLineToPoint(c, 50.0f, 50.0f);
    CGContextStrokePath(c);
    */
}


- (void)drawRect:(CGRect)rect 
{
    CGContextRef c = UIGraphicsGetCurrentContext();
    
    CGFloat red[4] = {0.5f, 0.0f, 0.5f, 1.0f};
    CGContextSetStrokeColor(c, red);
    CGContextBeginPath(c);
    CGContextMoveToPoint(c, 50.0f, _yLoaction);
    CGContextAddLineToPoint(c, 320.0f, _yLoaction);
    CGContextStrokePath(c);
    
    [super drawRect:rect];
}


@end
