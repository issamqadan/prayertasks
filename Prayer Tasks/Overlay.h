//
//  Overlay.h
//  Guided Calendar
//
//  Created by Issam Qadan on 12/04/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@protocol OverlayTappedDelegate;

@interface Overlay : UIView 
{
    BOOL bDontTouch;
    NSMutableArray *viewsToRemove;
    BOOL bDissmissMenu;
    BOOL bDissmissPrayerView;
    BOOL bDissmissNewEventView;
    UILabel *caption;
    
@private
    id<OverlayTappedDelegate> delegate;
}

//@property (nonatomic, retain) id sender;
@property (assign) BOOL bDissmissNewEventView;
@property (assign) BOOL bDontTouch;
@property (assign) BOOL bDissmissMenu;
@property (assign) BOOL bDissmissPrayerView;
@property (nonatomic, retain) NSMutableArray *viewsToRemove;
@property (nonatomic, assign) id<OverlayTappedDelegate> delegate;
//@property (retain, nonatomic) UIView *containor;

@property (assign) UILabel *caption;

-(void)dismissMe;

@end

@protocol OverlayTappedDelegate
-(void)dissmissNewEventView:(Overlay *)oview;
-(void)dismissMewithOverlayView:(id)oview andViewsToRemove:(id)viewsToRemove;
-(void)dismissMenu:(Overlay *)oview;
-(void)dismissPrayerView:(Overlay *)oview;
@end