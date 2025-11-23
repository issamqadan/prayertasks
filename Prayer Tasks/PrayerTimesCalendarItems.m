//
//  PrayerTimesCalendarItems.m
//  Guided Cal
//
//  Created by Issam Qadan on 11/27/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import "PrayerTimesCalendarItems.h"

@implementation PrayerTimesCalendarItems

@synthesize eventStore, defaultCalendar,eventsList;

- (id)init
{
    self = [super init];
    if (self) 
    {
        self.eventStore = [Shared getEventStore];//[[EKEventStore alloc] init];
        self.eventsList = [[NSMutableArray alloc] initWithArray:0];
        self.defaultCalendar = [self.eventStore defaultCalendarForNewEvents];
    }
    
    return self;
}
/*
 (int)beforeOrAfter: 1 before 2 after
 (int)numberOfMinutes: 1-60
 (int)prayerTime: 0 fajr, 1 shurug, 2 thuhr, 3 asr, 4 maghreb, 5 isha
 */
-(EKEvent *)addPrayEvent:(NSString *)eventTitle :(NSDate *)onDate :(int)duration :(BOOL)isAfter :(int)minutes :(int)atPrayerTime
{
    EKEvent *event  = [EKEvent eventWithEventStore:self.eventStore];
    event.title     = eventTitle;
    
    event.startDate = [[NSDate alloc] init];
    event.endDate   = [[NSDate alloc] initWithTimeInterval:600 sinceDate:event.startDate];
    
    [event setCalendar:[eventStore defaultCalendarForNewEvents]];
    //NSError *err;
    //[eventStore saveEvent:event span:EKSpanThisEvent error:&err]; 
    
    return event;
}

@end
