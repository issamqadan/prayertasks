//
//  InviteContactViewController.h
//  Guided Cal
//
//  Created by Issam Qadan on 5/31/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@protocol TextEnteredDelegate;

@interface InviteContactViewController : UIViewController<UITextFieldDelegate>

@property (retain, nonatomic) IBOutlet UINavigationBar *topBar;
@property (retain, nonatomic) IBOutlet UIBarButtonItem *btnDone;
@property (retain, nonatomic) IBOutlet UIBarButtonItem *btnCancel;

@property (retain, nonatomic) IBOutlet UITextField *txt;
@property (assign, nonatomic) id<TextEnteredDelegate> delegate;
@property (retain, nonatomic) NSString *_contact;

-(IBAction)tapDone:(id)sender;
-(IBAction)tapCancel:(id)sender;

@end

@protocol TextEnteredDelegate
-(void)textEntered:(InviteContactViewController *)controller;
@end
