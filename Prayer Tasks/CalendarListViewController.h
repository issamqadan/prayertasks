//
//  CalendarListViewController.h
//  Guided Cal
//
//  Created by Issam Qadan on 2/1/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "CalendarPeriodsViewController.h"
#import "DateNavigationController.h"

@protocol CalendarListViewDelegate;

@interface CalendarListViewController : UIViewController<navigateDateDelegate, UITableViewDelegate, UITableViewDataSource>
{
    UISwipeGestureRecognizer *pageNextNagigationRecognizer;
    UISwipeGestureRecognizer *pagePrevNagigationRecognizer;
    
    DateNavigationController *DateNav;
    EKEventStore *eventStore;
    UITableView *TableViewList;
    
    NSArray *EventList;
    NSMutableArray *PrayerTimes;
    
    NSArray *eventListNight;
    NSArray *eventListFajr;
    NSArray *eventListShuruq;
    NSArray *eventListThuhr;
    NSArray *eventListAsr;
    NSArray *eventListMaghrib;
    NSArray *eventListIsha;
    
    NSMutableArray *eventPrayerList;
    
    NSArray *prayerSections;
    
    NSArray *_colors;
    NSArray *_txtColor;
    
    NSDate *curDate;
    
    NSIndexPath *_curSelectedEventIndexPath;
    
@private
    id<CalendarListViewDelegate> delegate;
    
}

@property (retain, nonatomic) UISwipeGestureRecognizer *pageNextNagigationRecognizer;
@property (retain, nonatomic) UISwipeGestureRecognizer *pagePrevNagigationRecognizer;

@property (retain, nonatomic) NSIndexPath *_curSelectedEventIndexPath;

@property (retain, nonatomic) DateNavigationController *DateNav;

@property (retain, nonatomic) NSArray *_colors;
@property (retain, nonatomic) NSArray *_txtColor;

@property (retain, nonatomic) EKEventStore *eventStore;
@property (retain, nonatomic) NSArray *prayerSections;

@property (retain, nonatomic) NSMutableArray *eventPrayerList;

@property (retain, nonatomic) NSArray *eventListNight;
@property (retain, nonatomic) NSArray *eventListFajr;
@property (retain, nonatomic) NSArray *eventListShuruq;
@property (retain, nonatomic) NSArray *eventListThuhr;
@property (retain, nonatomic) NSArray *eventListAsr;
@property (retain, nonatomic) NSArray *eventListMaghrib;
@property (retain, nonatomic) NSArray *eventListIsha;

@property (retain, nonatomic) NSDate *curDate;

@property (retain, nonatomic) IBOutlet UITableView *TableViewList;

@property (retain, nonatomic) NSArray *EventList;
@property (retain, nonatomic) NSMutableArray *PrayerTimes;

@property (assign, nonatomic) id<CalendarListViewDelegate> delegate;

-(NSArray *)getEventsAfterPrayer:(int)prayerIndex;
- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil andWithCurDate:(NSDate *)inDate andEventList:(NSArray *)events andPrayerTimes:(NSMutableArray *)prayerTimes;
-(void)setupEventPrayerList;
-(IBAction)pressDone:(id)sender;
-(void)insertDN;
-(void)navigateToDate :(BOOL)animate :(int)dir;
@end

@protocol CalendarListViewDelegate
-(void)calendarEditEvent:(CalendarListViewController *)controller:(EKEvent *)curEvent;
-(void)calendarDeleteEvent:(CalendarListViewController *)controller:(EKEvent *)curEvent;
-(void)calendarMoveNext:(CalendarListViewController *)controller;
-(void)calendarMovePrev:(CalendarListViewController *)controller;
@end
