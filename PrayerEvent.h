//
//  PrayerEvent.h
//  Guided Cal
//
//  Created by Issam Qadan on 3/20/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface PrayerEvent : NSObject{}
/*{
    NSString *eventId;
    int prayerIndex;
    int beforeOrAfter;
    int duration;
    int gapAmount;
}*/

@property (retain, nonatomic) NSString *eventString;
@property (retain, nonatomic) NSString *eventId;
@property (assign) int prayerIndex;
@property (assign) int beforeOrAfter;
@property (assign) int duration;
@property (assign) int gapAmount;

@property (assign) int m_alertOption;
@property (assign) int m_repeatOption;

-(id)initWithEventId:(NSString *)iniEventID andPrayerIndex:(int)iniPrayerIndex andWithBeforeOrAfter:(int)iniBeforeOrAfter andWithDuration:(int)iniDuration andWithGapAmmount:(int)iniAmount;
-(id)initWithString: (NSString *)inEventID;
-(void)savePrayerEvent;
-(void)setPrayerEventString;
-(NSString *)toString;
-(void)deletePrayerEvent;
+(PrayerEvent *)getEventFromString:(NSString *)eventID:(NSString *)eventString;

+(NSMutableArray *)getAllPrayerEvents;


@end
