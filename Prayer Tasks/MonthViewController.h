//
//  MonthViewController.h
//  Guided Cal
//
//  Created by Issam Qadan on 11/23/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "MonthStripSelector.h"
#import "CalendarPeriodsViewController.h"
#import "CalendarListViewController.h"
#import "PrayerListDataSource.h"


@protocol MonthDayPickedDelegate;

@interface MonthViewController : UIViewController<EventListIsGroups, DateScrollerPickedDelegate, UITableViewDelegate, UITableViewDataSource>
{
@private
    id<MonthDayPickedDelegate> delegate;
    CalendarPeriodsViewController *activeCalPVC;
    MonthStripSelector *monthScroller;
    
    NSCalendar *Mycal;
    NSCalendar *cal;
    
    int _prevIndex;
    
    UISwipeGestureRecognizer *pageNextNagigationRecognizer;
    UISwipeGestureRecognizer *pagePrevNagigationRecognizer;
    
    NSDateComponents *weekdayComponents;
    NSDateComponents *compA;
    NSDateComponents *compB;
    NSDateComponents *currentHighLightDateComp;
    
    UIImageView *imgView;
    
    NSInteger currentDay; 
    NSInteger currentMonth;
    NSInteger currentYear;
    
    UIBarButtonItem *_btnNext;
    UIBarButtonItem *_btnPrev;
    UINavigationBar *_topBar;
    
    int _month;
    int _year;
    
    NSArray * _dayNames;
    NSArray  * _monthNames;  
    UIButton *btnDay;
    
    IBOutlet UILabel *lblMonth;
    IBOutlet UIButton *btnNext;
    IBOutlet UIButton *btnPre;
    
    UILabel *lblDay;
    NSInteger globWeekDay;
    IBOutlet UIView *MainView;
    UIToolbar *bar;
    
    UISegmentedControl *switcher;
    
    PrayerListDataSource *eventListGroupByPrayerSource;
    
    int m_curMonth;
    int m_curDay;
    int m_curYear;
}

@property (retain, nonatomic) IBOutlet UIBarButtonItem *btnActionMenu;

@property (retain, nonatomic) NSArray *thisMonthEventList;

@property (retain, nonatomic) PrayerListDataSource *eventListGroupByPrayerSource;

@property (retain, nonatomic) UIButton *_preBtn;

@property (retain, nonatomic) UIImage *_prevBtnImg;

@property (retain, nonatomic) UITableView *eventsTable;

@property (retain, nonatomic) NSArray *events;

@property (retain, nonatomic) NSDate *curDate;
@property (assign) int _prevIndex;

@property (retain, nonatomic) IBOutlet UIImageView *imgView;

@property (retain, nonatomic) IBOutlet UINavigationBar *_topBar;
@property (retain, nonatomic) IBOutlet UIBarButtonItem *_btnNext;
@property (retain, nonatomic) IBOutlet UIBarButtonItem *_btnPrev;


@property (retain, nonatomic) IBOutlet UISegmentedControl *switcher;
@property (retain, nonatomic) IBOutlet UIBarButtonItem *btnGoToToday;

@property (retain, nonatomic) IBOutlet UIToolbar *bar;

@property (retain, nonatomic) UISwipeGestureRecognizer *pageNextNagigationRecognizer;
@property (retain, nonatomic) UISwipeGestureRecognizer *pagePrevNagigationRecognizer;
@property (retain, nonatomic)  CalendarPeriodsViewController *activeCalPVC;

@property (retain, nonatomic) EKEventStore *_activeEventStore;

@property (retain, nonatomic)  MonthStripSelector *monthScroller;

@property (retain, nonatomic) UIButton *btnDay;
@property (nonatomic, assign) id<MonthDayPickedDelegate> delegate;

-(IBAction)invokeActionMenu:(id)sender;

-(id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil andWithPrevIndex:(int)prevIndex andWithActiveDate:(NSDate *)indate;
-(void)refreshEvents:(NSDate *)_date;

-(NSMutableArray *)getEventsForAMonth:(NSDate *)startDate :(NSDate *)endDate;

-(int)getNumberOfDaysForAMonth:(int)month :(int)year;

-(void)animateDateNavigator;
//-(NSMutableArray *)getEventsForMonth:(int)month;

-(IBAction)nextMonth:(id)sender;
-(IBAction)preMonth:(id)sender;
-(void)DrawMonth;
-(void)BtnDayClicked:(id)sender;
-(BOOL)isCurrentDate;
-(IBAction)goToToday:(id)sender;
-(void)updateNavigateBtnsCaption:(NSDate *)curDate;

-(void)navigateMonth:(BOOL)nextMonth;

-(NSArray *)getEventsForMonth:(int)month:(int)year;

-(NSArray *)getEventsForADay:(NSDate *)inDate;
-(void)gotoDate:(NSDate *)dateTogoTo;
-(IBAction)pressDone:(id)sender;


@end

@protocol MonthDayPickedDelegate
-(void)monthViewInvokedActionMenu:(MonthViewController *)controller;
-(void)dayPicked:(NSDate *)datePicked;
-(void)viewIsDismissed;
-(void)swithToDayView:(id)sender;
-(void)swithToListView:(id)sender;
-(void)monthViewpickedEvent:(MonthViewController *)controller: (EKEvent *)event;
@end
