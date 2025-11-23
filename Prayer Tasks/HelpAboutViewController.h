//
//  HelpAboutViewController.h
//  Guided Cal
//
//  Created by Issam Qadan on 5/30/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "WebViewController.h"
@interface HelpAboutViewController : UIViewController<UITableViewDelegate, UITableViewDataSource>

@property (retain, nonatomic) IBOutlet UITableView *HelpInfo;
@property (retain, nonatomic) IBOutlet UIImageView *iconImgView;
@property (retain, nonatomic) IBOutlet UIToolbar *topBar;
@property (retain, nonatomic) IBOutlet UIBarButtonItem *btnDone;

@property (retain, nonatomic) NSArray *helpAboutInfo;

-(IBAction)tapDone:(id)sender;

@end
