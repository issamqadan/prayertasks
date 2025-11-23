//
//  RootViewController.h
//  Prayer Tasks
//
//  Created by Issam S Qadan on 9/18/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "WaitingViewController.h"
#import "PrayerPeriodsViewController.h"
#import "PrayerFactory.h"
#import <UIKit/UIKit.h>
#import <Foundation/Foundation.h>
#import "CalViewController.h"
#import "CalendarPeriodsViewController.h"
#import "DateNavigationController.h"
#import "MonthViewController.h"
#import "mnuViewController.h"
#import "Overlay.h"
#import "AddPrayerEventViewController.h"
#import "PrayerEventListViewController.h"

#import "SettingUpViewController.h"

//#import <EventKit/EventKit.h>
//#import <EventKitUI/EventKitUI.h>
#import "CalendarListViewController.h"
#import "NewEventViewController.h"
#import "ListOfCalendarsViewController.h"
#import "TodayGotoViewMenuController.h"


@interface RootViewController : UIViewController <CaledendarSelectedDelegate, EventCreateDelegate, CalendarListViewDelegate, UITextFieldDelegate, OverlayTappedDelegate, UIActionSheetDelegate, menuItemSelectionDelegate, MonthDayPickedDelegate, EKEventEditViewDelegate, navigateDateDelegate, WaitingDelegate, UITableViewDelegate, UITableViewDataSource, UINavigationControllerDelegate, NSFetchedResultsControllerDelegate, MKReverseGeocoderDelegate, CLLocationManagerDelegate, prayerCalculatedDelegate, prayPeriodReadyDelegate, CalendarPeriodDelegate, pickedPrayerEventDelegete, settingsDelegate, UIActionSheetDelegate, PrayerEventEditDelegate, pickedModeDelegate>
{
    SEL *editAction;
    int _prevSelected;
    BOOL _approximatedTime;
    NSMutableArray *_sycnEventList;
    EKEvent *_syncEvent;
    int _syncPrayerIndex;
    int _syncMinutesBeforeOrAfterPrayer;
    BOOL _synBeforeOrAfter;
    int _synctotalUpdates;
    int _syncCurrentUpdate;
    int _syncEventDuration;
    
    AddPrayerEventViewController *_syncAddPrayerEventViewController;
    
    EKEventStore *_syncEventStore;
    
    EKEventViewController *detailViewController;
    
    DateNavigationController *DataNavigator;
    UISwipeGestureRecognizer *pageNextNagigationRecognizer;
    UISwipeGestureRecognizer *pagePrevNagigationRecognizer;
    
    CalendarPeriodsViewController *calEventsVC;
    WaitingViewController *waitor;
    NSString *imgName;
    UITableView *calTableView;
    //CLLocationManager *locationManager;
    //NSString *cityName;
    int _curIndex;
    int _prayerIndex;
    
    BOOL _prayerPeriod;
    
    SavedSettings *curSavedSettings;
    
    PrayerFactory *pf;
    NSMutableArray *prayerTimesHourByHour;
    NSMutableArray *prayerColors;
    UIColor *curPrayerColor;
    UIColor *prevPrayerColor;
    
    PrayerPeriodsViewController *prayerPeriodVC;
    
    NSDate *prayerDate;
    NSDate *curDayTime;
    BOOL _initialLoad;
    
    UIView *dview;
    
    int _curPrayerIndex;
    NSTimer *_progressWatcher;
    //UIView *rootView;
    
    UISegmentedControl *_calView;
    MonthViewController *_activeMonthView;
    CalendarListViewController *_activeCalendarListVC;
    //UIToolbar *calViewBar;
    
    
}

@property (retain, nonatomic) NSTimer *waiter;

@property (assign) BOOL bCalendarSelectionChanged;
@property (retain, nonatomic) EKEvent *_editEvent;
@property (retain, nonatomic) NSString *_curEditEventTitle;
@property (retain, nonatomic) NSString *_curEditEventLocation;
@property (retain, nonatomic) NSString *_curEditEventNote;

@property (retain, nonatomic) AddPrayerEventViewController *_syncAddPrayerEventViewController;

@property (retain, nonatomic) CalendarListViewController *_activeCalendarListVC;

@property (assign) int _syncEventDuration;
@property (retain, nonatomic) MonthViewController *_activeMonthView;

@property (assign) int _synctotalUpdates;
@property (assign) int _syncCurrentUpdate;

//@property (nonatomic, retain) CLLocationManager *locationManager;

@property (retain, nonatomic) NSTimer *_progressWatcher;
@property (retain, nonatomic) EKEvent *_syncEvent;
@property (assign) int _syncPrayerIndex;
@property (assign) int _syncMinutesBeforeOrAfterPrayer;
@property (assign) BOOL _synBeforeOrAfter;

@property (retain, nonatomic) EKEventStore *_syncEventStore;


@property (retain, nonatomic) NSMutableArray *_sycnEventList;

@property (retain, nonatomic) SavedSettings *curSavedSettings;

@property (assign) BOOL _initialLoad;

@property (retain, nonatomic) EKEventViewController *detailViewController;

@property (retain, nonatomic) DateNavigationController *DataNavigator;

@property (retain, nonatomic) UISwipeGestureRecognizer *pageNextNagigationRecognizer;
@property (retain, nonatomic) UISwipeGestureRecognizer *pagePrevNagigationRecognizer;

@property (retain, nonatomic) WaitingViewController *waitor;

@property (retain, nonatomic) CalendarPeriodsViewController *calEventsVC;

@property (retain, nonatomic) NSString *imgName;

@property (retain, nonatomic) IBOutlet UITableView *calTableView;
@property (retain, nonatomic) IBOutlet UIView *dview;
//@property (retain, nonatomic) IBOutlet UIView *rootView;

@property (nonatomic, retain) NSDate *prayerDate;
@property (nonatomic, retain) NSDate *curDayTime;
@property (nonatomic, retain) NSFetchedResultsController *fetchedResultsController;
@property (nonatomic, retain) NSManagedObjectContext *managedObjectContext;

@property (nonatomic, retain) PrayerFactory *pf;
@property (nonatomic, retain) NSMutableArray *prayerTimesHourByHour;
@property (nonatomic, retain) NSMutableArray *prayerColors;

@property (nonatomic, retain) UIColor *curPrayerColor;
@property (nonatomic, retain) UIColor *prevPrayerColor;

@property (nonatomic, retain) PrayerPeriodsViewController *prayerPeriodVC;

@property (nonatomic, retain) IBOutlet UISegmentedControl *_calView;
//@property (nonatomic, retain) IBOutlet UIToolbar *calViewBar;

-(void)showNoAccessToCalendarView;
-(void)loadGotoView;
-(void)pickToday:(id)sender;
-(void)showGotoMenu:(id)sender;
//@property (nonatomic, retain) NSString *cityName;
-(void)updateCalendarCountCaption;
-(IBAction)showCalendarList:(id)sender;
-(void)showCal:(id)sender;
-(void)loadSettingView;
-(void)loadNewPrayerEvent;
-(void)deletePickedEvent:(BOOL)thisEvent;
-(void)switchView:(id)sender;
-(void)loadEventVCForEventEdit:(EKEvent *)curEvent:(id)controller;
-(NSString *)getDayOfTheWeekFromNSDate:(NSDate *)inDate;
-(void)animateDateNavigator;
-(void)showMsg:(NSString *)msg;
-(EKEvent *)calculatePrayerForDate:(EKEvent *)curEvent;
- (NSString*)GUIDString;
-(void)showPrayerTimes:(int)prayerIndex;
-(void)deleteEventBasedOnTitle;
-(int)getApproximatedMinutes:(int)inMinute :(int)nearstNth;
-(void)addEventChangeNotificationObserver;
-(void)removeEventChangeNotificationObserver;
-(void)processGuidingDates;
-(void)updateCalendarList:(NSDate *)curDate;
-(void)updateCalWithGuidance;
-(void)showHideToolbar:(BOOL)state;
-(void)saveCurrentSettings;
-(Overlay *)showOverlay;
-(void)gotoDateUsingDatePicker:(NSDate *)toDate;
-(void)loadPrayerView;
-(void)scrollToCurrentHour;
-(void)showHidePrayerOverlay:(BOOL)show;
-(void)addRemoveDateNav:(BOOL)state;
-(void)insertPrayerTimesPointers;
-(void)navigateToDate:(NSDate *)toDate :(BOOL)animate :(int)dir;
-(int)deleteEvent:(NSString *)eventTitle withStartDateRange:(NSDate *)startDate andEndDate:(NSDate *)endDate;
-(void)addEvent:(id)sender;
-(void)refresh;
-(void)dismissMenuFromAll;
-(void)AddPrayer:(id)sender;
-(void)insertTimePointer;
+(float)getYLocation:(MyTime *)curPrayerTime :(float) scale;
@end
