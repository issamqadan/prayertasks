//
//  PrayerListDataSource.h
//  Guided Cal
//
//  Created by Issam Qadan on 5/9/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import <Foundation/Foundation.h>

@protocol EventListIsGroups;

@interface PrayerListDataSource : NSObject
{
    NSDate *inDate;
    NSArray *allEvents;
    NSMutableArray *allEventsGrouped;
    NSMutableArray *prayerTimes;
    NSArray *prayerSections;
    
@private
    id<EventListIsGroups> delegate;
}

@property (nonatomic, assign) id<EventListIsGroups> delegate;

@property (retain, nonatomic) NSDate *inDate;
@property (retain, nonatomic) NSArray *allEvents;
@property (retain, nonatomic) NSMutableArray *allEventsGrouped;
@property (retain, nonatomic) NSMutableArray *prayerTimes;
@property (retain, nonatomic) NSArray *prayerSections;

-(id)initWithDate:(NSDate *)_date andWithPrayerTimes:(NSMutableArray *)_prayerTimes andWithEvents:(NSArray *)_events;
-(UIView *)getSectionViewForIndexSection:(int)section;
-(NSArray *)getEventsAfterPrayer:(int)prayerIndex;
-(void)setupEventPrayerList;
-(void)updateList:(NSDate *)_inDate;

@end

@protocol EventListIsGroups
-(void)refreshTable:(PrayerListDataSource *)controller;
@end
