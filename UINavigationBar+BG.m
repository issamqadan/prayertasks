//
//  UINavigationBar+BG.m
//  Guided Cal
//
//  Created by Issam Qadan on 1/2/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import "UINavigationBar+BG.h"

@implementation UINavigationBar_BG

- (id)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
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

- (void)drawRect:(CGRect)rect 
{
	[super drawRect:rect];
    // Drawing code	
	//UIImage *img =self.backgroundImage;// [UIImage imageNamed: @"woodnav.png"];
	CGContextRef context = UIGraphicsGetCurrentContext();
	//CGContextDrawImage(context, CGRectMake(0, 0, 320, self.frame.size.height), img.CGImage);	
	UIColor *color = [UIColor brownColor];
	//CGContextRef context = UIGraphicsGetCurrentContext();
	CGContextSetFillColor(context, CGColorGetComponents( [color CGColor]));
	CGContextFillRect(context, rect);
}


@end
