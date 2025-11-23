//
//  Overlay.h
//  ABCTasks
//
//  Created by Issam Qadan on 4/1/10.
//  Copyright 2010 Planar System. All rights reserved.
//

#import <UIKit/UIKit.h>

@class RootViewController;

@interface Overlay : UIView 
{
	RootViewController *rvc;

}

@property (nonatomic, retain) RootViewController *rvc;

-(BOOL)removeViewWithTag:(int)viewTag;
-(void)dismissMe;

@end
