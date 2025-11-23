//
//  PrayerTimesCalendarItems.h
//  Guided Cal
//
//  Created by Issam Qadan on 11/27/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import <Foundation/Foundation.h>

//#import <EventKit/EventKit.h>
//#import <EventKitUI/EventKitUI.h>

@interface PrayerTimesCalendarItems : NSObject
{
    EKEventStore *eventStore;
	EKCalendar *defaultCalendar;
	NSMutableArray *eventsList;
}

@property (retain, nonatomic) EKEventStore *eventStore;
@property (retain, nonatomic) EKCalendar *defaultCalendar;
@property (retain, nonatomic) NSMutableArray *eventsList;


-(EKEvent *)addPrayEvent:(NSString *)eventTitle :(NSDate *)onDate :(int)duration :(BOOL)isAfter :(int)minutes :(int)atPrayerTime;

@end
