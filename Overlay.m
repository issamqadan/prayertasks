//
//  Overlay.m
//  ABCTasks
//
//  Created by Issam Qadan on 4/1/10.
//  Copyright 2010 Planar System. All rights reserved.
//

#import "Overlay.h"
#import "RootViewController.h"

@implementation Overlay

@synthesize rvc;

- (void)touchesEnded:(NSSet *)touches withEvent:(UIEvent *)event
{
	[self removeViewWithTag:85];
	[self removeViewWithTag:33];
	[self removeViewWithTag:66];
	[self removeFromSuperview];
}

-(void)dismissMe
{
	[self removeFromSuperview];
}

-(BOOL)removeViewWithTag:(int)viewTag
{

	for (UIView *cv in self.rvc.view.window.subviews)
	{
		if (cv.tag == viewTag)
		{
			[cv removeFromSuperview];
			
			//[cv release];
			
			return YES;
		}
		
	}
	return NO;
}

@end
