//
//  PrayerPickerViewController.h
//  Guided Cal
//
//  Created by Issam Qadan on 12/29/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "ItemSelectViewController.h"
#import "PrayerFactory.h"

@protocol PrayerPickerDelegate;

@interface PrayerPickerViewController : UIViewController<UITableViewDelegate, UITableViewDataSource, ItemSelectionDelegate, UIPickerViewDelegate, UIPickerViewDataSource>
{
    UISegmentedControl *segBeforeOrAfter;
    UILabel *_pickerGapLabel;
    
    UILabel *_durationMinLabel;
    UILabel *_durationHoursLabel;
    
    PrayerFactory *_pf;
    UITableView *ppTableView;
    UIDatePicker *datePicker;
    UIPickerView *prayerPicker;
    
    UIView *_durationView;
    
    UIPickerView *durationPickerView;
    
    NSArray *beforeAfterList;
    
    NSArray *hoursCap;
    NSArray *minCap;
    
    NSDate *_pickedDate;
    int _prayerIndex;
    int _duration;
    int _gapValue;
    int _beforeOrAfter;
    
    BOOL __bDateSelected;
    
    UINavigationController *navController;
    
    NSMutableArray *_prayerTimes;
    NSMutableArray *_gapsAmount;
    NSMutableArray *_beforeOrAfterList;
    
    NSIndexPath *_seletedRow;
    
    UINavigationBar *topBar;
 
@private
    id<PrayerPickerDelegate> delegate;
}

@property (retain, nonatomic) IBOutlet UINavigationBar *topBar;

@property (retain, nonatomic) NSIndexPath *_seletedRow;

@property (retain, nonatomic) NSArray *hoursCap;
@property (retain, nonatomic) NSArray *minCap;

@property (retain, nonatomic) UILabel *_durationMinLabel;
@property (retain, nonatomic) UILabel *_durationHoursLabel;

@property (retain, nonatomic) UIView *_durationView;

@property (retain, nonatomic) NSArray *beforeAfterList;

@property (retain, nonatomic) UILabel *_pickerGapLebel;
@property (retain, nonatomic) PrayerFactory *_pf;

@property (retain, nonatomic) UISegmentedControl *segBeforeOrAfter;

@property (retain, nonatomic) IBOutlet UIPickerView *prayerPicker;

@property (retain, nonatomic) UIPickerView *durationPickerView;

@property (retain, nonatomic) IBOutlet UITableView *ppTableView;
@property (retain, nonatomic) IBOutlet UIDatePicker *datePicker;

@property (retain, nonatomic) IBOutlet UINavigationController *navController;

@property (retain, nonatomic) NSMutableArray *_prayerTimes;
@property (retain, nonatomic) NSMutableArray *_gapsAmount;
@property (retain, nonatomic) NSMutableArray *_beforeOrAfterList;

@property (assign, nonatomic) id<PrayerPickerDelegate> delegate;

@property (retain, nonatomic) NSDate *_pickedDate;
@property (assign) int _prayerIndex;
@property (assign) int _duration;
@property (assign) int _gapValue;
@property (assign) int _beforeOrAfter;

-(void)presentDatePicker;
-(void)presentDatePicker:(BOOL)DontAnimate;

-(IBAction)pressDone:(id)sender;
-(IBAction)pressCancel:(id)sender;
-(IBAction)pickedDate:(id)sender;

-(NSString *)getDateString:(NSDate *)inDate;

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil withPickedDate:(NSDate *)inDate;
@end

@protocol PrayerPickerDelegate
-(void)prayerIsPicked:(PrayerPickerViewController *)prayerPickerViewController withPrayerIndex:(int)prayerIndex andWithDate:(NSDate *)pickedDate andWithDuration:(int)iDuration andWithGAP:(int)iGapValue andWithBeforeOrAfter:(int)iBeforeOrAfter;
-(void)prayerPickerCancelled:(PrayerPickerViewController *)prayerPickerViewController;
@end
