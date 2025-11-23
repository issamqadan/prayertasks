//
//  MyTime.h
//  Prayer Tasks
//
//  Created by Issam S Qadan on 9/19/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MyDate.h"

@interface MyTime : NSObject
{
    int hour;
    int minute;
    int second;
    
    NSDate *curDate;
    
    NSString *enPrayerLabel;
    NSString *arPrayerLabel;
    
    id onMyDate;
    
    MyDate *calcuationDate;
}

@property (nonatomic, retain) NSString *enPrayerLabel;
@property (nonatomic, retain) NSString *arPrayerLabel;

@property (nonatomic, retain) MyDate *calcuationDate;

@property (nonatomic, retain) id onMyDate;

@property (assign) int hour;
@property (assign) int minute;
@property (assign) int second;

@property (nonatomic, retain) NSDate *curDate;

+(id)addHour:(MyTime *)mTime :(int)iHour andAddMinutes:(int)iMinutes;
-(id)initWithHour:(double)dHour;
-(id)initWithNSDate:(NSDate *)time;
-(id)initWithHour:(int)iHour andWithMinutes:(int)iMinutes andWithSeconds:(int)iSeconds;
-(NSString *)toString;
-(NSString *)toString:(BOOL)showAMPM;
-(NSString *)toString:(BOOL)showAMPM:(BOOL)showLong;

-(NSDate *)getNSDate;

@end
