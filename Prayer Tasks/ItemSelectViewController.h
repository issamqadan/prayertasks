//
//  ItemSelectViewController.h
//  Guided Cal
//
//  Created by Issam Qadan on 11/30/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "CustomeAnglesViewController.h"

@protocol ItemSelectionDelegate;


@interface ItemSelectViewController : UIViewController<UITableViewDataSource, UITableViewDelegate, updateCustomeValueDelgate>
{
    int _viewControllersStackCount;
    UILabel *lblMsg;
    
    NSString *switchCaption;
    BOOL switchValue;
    
    NSString *msg;
    UITableView *TableView;
    NSMutableArray *choices;
    
    UITableViewCell *curCell;
    
    int selection;
    BOOL bNav;
    
    UINavigationBar *topBar;
    
    int tag;
    
    BOOL _bDoneIsTapped;
    
@private
    id<ItemSelectionDelegate> delegate;
}

@property (assign) int autoSelectValue;
@property (retain, nonatomic) NSString *switchCaption;
@property (assign) BOOL switchValue;

@property (assign) BOOL bSettingsIsCurrentParent;

@property (assign) BOOL bTopItemIsCustomize;
@property (assign) BOOL bLocationDisplayMode;

@property (assign) BOOL bReadOnly;
@property (assign) BOOL bRemoveTopBar;

@property (retain, nonatomic) IBOutlet UILabel *lblMsg;
@property (retain, nonatomic) IBOutlet UINavigationBar *topBar;
@property (assign) BOOL bNav;

@property (retain, nonatomic) IBOutlet UITableView *TableView;
@property (retain, nonatomic) NSMutableArray *choices;
@property (retain, nonatomic) UITableViewCell *curCell;
@property (retain, nonatomic) NSString *msg;

@property (assign) int selection;
@property (assign) int tag;

@property (nonatomic, assign) id<ItemSelectionDelegate> delegate;

-(void)updateCustomValue:(id)sender;

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil withChoices:(NSMutableArray *)inChoices andWithMsg:(NSString *)inMsg;
/*- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil withAutoSwitch:(NSString *)inWwitchCaption andWithSwitchValue:(BOOL) inSwitchValue withChoices:(NSMutableArray *)inChoices andWithMsg:(NSString *)inMsg;*/
- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil withAutoSwitch:(NSString *)inWwitchCaption andWithSwitchValue:(BOOL) inSwitchValue withChoices:(NSMutableArray *)inChoices andWithMsg:(NSString *)inMsg andWithAutoSelectValue:(int)inAutoSelect;

-(IBAction)pressCancel:(id)sender;
-(IBAction)pressDone:(id)sender;
-(void)turnOnOff:(id)sender;

-(int)isPushedOrPopped;

@end

@protocol ItemSelectionDelegate

@optional
-(void)switchChanged:(ItemSelectViewController *)itemSelectViewController withSwitchValue:(BOOL)switchValue;
-(void)itemSelected:(ItemSelectViewController *)itemSelectViewController withItemIndexSelected:(int)selectedIndex;
-(void)itemSelectionCancelled:(ItemSelectViewController *)itemSelectViewController;
-(void)itemSelectedForCustom:(ItemSelectViewController *)itemSelectViewController;
@end