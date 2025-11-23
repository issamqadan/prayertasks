//
//  AddPrayerEventViewController.h
//  Guided Cal
//
//  Created by Issam Qadan on 11/18/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "ItemSelectViewController.h"
#import "PrayerPickerViewController.h"
#import "TextFieldCell.h"
#import "DatePickerViewController.h"
#import "InviteContactViewController.h"

@protocol pickedPrayerEventDelegete;

@interface AddPrayerEventViewController : UIViewController<datePickedDelegate, PrayerPickerDelegate, UITableViewDelegate, UITableViewDataSource, UITextFieldDelegate, ItemSelectionDelegate, TextEnteredDelegate, UIActionSheetDelegate>
{
    
    NSArray *_cals;
    NSString *alertOptions;
    NSString *alertOptionsValues;

    NSMutableArray *repeatOptions;
    NSMutableArray *sections;
    NSMutableArray *rows;
    BOOL _shortMode;
    NSDate *_activeDate;
    UITextField *txtTitle;
    UITextField *txtLocation;
    UITextView *txtvNote;
    UITextField *txtPrayerIndex;
    UITextField *txtGap;
    UITextField *txtDuration;
    UITextField *txtBeforeOrAfer;
    
    UITextField *_activeTXT;
    
    UITableView *prayerTimes;
    UISegmentedControl *seqBeforeOrAfter;
    NSMutableArray *prayerTimesList;
    
    NSDate *startDate;
    NSDate *endDate;
    
    int pickedAlarmOptions;
    int pickedCalendar;
    int pickedRepeatOption;
    int pickedPrayer;
    int iBeforeOrAfer;
    int bufferPeriod;
    int duration;
    NSString *strNote;
    int repeatOption;
    NSString *strTitle;
    NSString *strLocation;
    
    BOOL bRepeatEnabled;
    
    UINavigationController *navController;
    UINavigationBar *bar;
    
@private
    id<pickedPrayerEventDelegete> delegate;
}

@property (assign) int _initialPrayerIndex;

@property (retain, nonatomic) UITextField *_activeTextField;

@property (retain, nonatomic) EKEventViewController *_activeEventViewController;

@property (retain, nonatomic) IBOutlet UIButton *_deleteEvent;
@property (retain, nonatomic) PrayerEvent *activePrayerEvent;
@property (assign) BOOL bEditMode;
@property (retain, nonatomic) EKEvent *curEvent;

@property (retain, nonatomic) NSString *alertOptionsValues;

@property (retain, nonatomic) NSArray *_cals;
@property (retain, nonatomic) IBOutlet UINavigationBar *bar;

@property (retain, nonatomic) NSString *alertOptions;
@property (retain, nonatomic) NSMutableArray *repeatOptions;
@property (retain, nonatomic) NSMutableArray *sections;
@property (retain, nonatomic) NSMutableArray *rows;
@property (retain, nonatomic) NSDate *_activeDate;

@property (retain, nonatomic) NSString *_contact;

@property (retain, nonatomic) IBOutlet UIBarButtonItem *btnDone;

@property (assign) BOOL bRepeatEnabled;

@property (assign) int pickedAlarmOptions;
@property (assign) int pickedCalendar;

@property (assign) int pickedRepeatOption;
@property (assign) int pickedPrayer;
@property (assign) int iBeforeOrAfer;
@property (assign) int bufferPeriod;
@property (assign) int duration;
@property (retain, nonatomic) NSString *strTitle;
@property (retain, nonatomic) NSString *strLocation;

@property (retain, nonatomic) UITextField *_activeTXT;

@property (retain, nonatomic) NSString *_curStrTitle;
@property (retain, nonatomic) NSString *_curStrLocation;
@property (retain, nonatomic) NSString *_curStrNote;

@property (retain, nonatomic) UITextField *txtDuration;
@property (retain, nonatomic) UITextField *txtTitle;
@property (retain, nonatomic) UITextField *txtLocation;
@property (retain, nonatomic) UITextView *txtvNote;
@property (retain, nonatomic) UITextField *txtBeforeOrAfer;

@property (retain, nonatomic) UITextField *txtGap;

@property (retain, nonatomic)UITextField *txtPrayerIndex;

@property (retain, nonatomic) NSDate *startDate;
@property (retain, nonatomic) NSDate *endDate;

@property (retain, nonatomic) NSString *strNote;
@property (assign) int repeatOption;

@property (retain, nonatomic) NSMutableArray *prayerTimesList;

@property (assign, nonatomic) id<pickedPrayerEventDelegete> delegate;
@property (retain, nonatomic) IBOutlet UITableView *prayerTimes;
@property (retain, nonatomic) IBOutlet UISegmentedControl *seqBeforeOrAfter;
@property (assign) BOOL bEventNotAccessible;

@property (retain, nonatomic) IBOutlet UINavigationController *navController;

-(void)initilizeStuff;
-(id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil andWithPrayerEvent:(PrayerEvent *)prayerEvent andWithEvent:(EKEvent *)event;
-(int)getDefaultCalendarIndex;
-(void)addRepeatEndDateRow;
-(IBAction)pressCancel:(id)sender;
-(IBAction)pressDone:(id)sender;

-(NSIndexPath *)getIndexPathForTag:(int)tag;
-(NSString *)getPickedPrayerCaption;

@end

@protocol pickedPrayerEventDelegete
-(void)editAsEvent:(AddPrayerEventViewController *)controller;
-(void)pickedEventOptions:(AddPrayerEventViewController *)addPrayerEventViewController;
-(void)cancelled:(AddPrayerEventViewController *)addPrayerEventViewController;
-(void)deleteCurrentEvent:(AddPrayerEventViewController *)controller;
@end
