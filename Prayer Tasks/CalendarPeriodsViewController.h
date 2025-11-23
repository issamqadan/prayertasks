//
//  CalendarPeriodsViewController.h
//  Prayer Tasks
//
//  Created by Issam Qadan on 11/3/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>
//#import <EventKit/EventKit.h>
//#import <EventKitUI/EventKitUI.h>


@protocol CalendarPeriodDelegate;

@interface CalendarPeriodsViewController : UIViewController<EKEventEditViewDelegate>
{
    EKEventStore *eventStore;
	EKCalendar *defaultCalendar;
	NSMutableArray *eventsList;
    NSMutableArray *eventBlocks;
    
    NSDate *curDate;
    NSArray *allCalendars;
    
    BOOL _allCalendar;
    
    id<CalendarPeriodDelegate> delegate;
}

@property (assign) BOOL _allCalendar;
@property (nonatomic, retain) NSMutableArray *eventBlocks;

@property (assign, nonatomic) id<CalendarPeriodDelegate> delegate;

@property (nonatomic, retain) EKEventStore *eventStore;
@property (nonatomic, retain) EKCalendar *defaultCalendar;
@property (nonatomic, retain) NSMutableArray *eventsList;
@property (nonatomic, retain) NSDate *curDate;
@property (nonatomic, retain) NSArray *allCalendars;

-(NSMutableArray *) getSelectedCalendars;

- (NSArray *) fetchEventsForToday;
- (NSArray *)fetchEventsForADay:(NSDate *)aDay;
- (EKEvent *)fetchEventForEventID:(NSString *)eventID withEventDate :(NSDate *)eDate;

-(void)_addEventsBlocks;
-(void)addEventsBlocks:(NSDate *)inDate;
-(void)_clearEventsBlocks;
-(void)_makeEventsFit;
-(void)addDropShaddow:(id)sender:(UIColor *)shaddowColor;

+(NSArray *)getEventsForADay:(NSDate *)aDay;

-(UIButton *)getEventBtn:(NSString *)eventID;

-(NSMutableArray *)getBtnsInRange:(id)sender;

@end

@protocol CalendarPeriodDelegate
-(void)didSelectAnEventForEdit:(EKEvent *)curEvent withBtn:(UIButton *)btn;
@end
