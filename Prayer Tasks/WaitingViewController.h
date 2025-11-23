//
//  WaitingVIewController.h
//  Prayer Tasks
//
//  Created by Issam Qadan on 10/30/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@protocol WaitingDelegate; 

@interface WaitingViewController : UIViewController

@property (assign, nonatomic) id<WaitingDelegate> delegate;

@property (retain, nonatomic) UIActivityIndicatorView *waitingIndicator;
@property (retain, nonatomic) UILabel *waitingLabel;
@property (retain, nonatomic) id containor;

-(void)start;
-(void)insertView:(id)viewToInsertInto;
-(id)initWithContainor:(id)inContainor;
-(void)updateWithCaption:(NSString *)caption;

@end

@protocol WaitingDelegate
-(void)waitStarted:(WaitingViewController *)waiter;
@end
