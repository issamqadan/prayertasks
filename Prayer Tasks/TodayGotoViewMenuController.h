//
//  TodayGotoViewMenuController.h
//  Guided Cal
//
//  Created by Issam Qadan on 7/8/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@protocol pickedModeDelegate; 

@interface TodayGotoViewMenuController : UIViewController
{

@private
    id<pickedModeDelegate> delegate;
}

@property (assign, nonatomic) id<pickedModeDelegate> delegate;
@property (retain, nonatomic) IBOutlet UIButton *btnToday;
//@property (retain, nonatomic) IBOutlet UIButton *btnGoto;
@property (retain, nonatomic) IBOutlet UIImageView *bgiv;

-(IBAction)tabMode:(id)sender;
-(void)updateBG;

@end

@protocol pickedModeDelegate
-(void)selectedMode:(TodayGotoViewMenuController *)controller:(int)pickedMode;
@end

