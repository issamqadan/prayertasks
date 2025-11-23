//
//  PrayerPeriodBlock.h
//  Prayer Tasks
//
//  Created by Issam Qadan on 10/25/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "MyTime.h"

@interface PrayerPeriodBlock : NSObject
{
    NSString *eventID;
    MyTime *startPeriod;
    MyTime *endPeriod;
    
    int _index;
    
    float height;
    CGRect blockRect;
    CGRect blockRectV;
    
    NSString *name;
    NSString *nameA;
    
    float fScale;
    float fWidth;
    float fxLocation;
    
    float fyLocation;
    
    NSDate *curDate;
    
    NSMutableArray *_PeriodCaptionE;
    NSMutableArray *_PeriodCaptionA;
    NSMutableArray *_PeriodCaptionEE;
}

@property (assign) int _index;

@property (retain, nonatomic) NSString *eventID;

@property (retain, nonatomic) NSMutableArray *_PeriodCaptionE;
@property (retain, nonatomic) NSMutableArray *_PeriodCaptionA;
@property (retain, nonatomic) NSMutableArray *_PeriodCaptionEE;

@property (retain, nonatomic) NSString *name;
@property (retain, nonatomic) NSString *nameA;

@property (retain, nonatomic) MyTime *startPeriod;
@property (retain, nonatomic) MyTime *endPeriod;
@property (retain, nonatomic) NSDate *curDate;

@property (assign) float height;
@property (assign) CGRect blockRect;
@property (assign) CGRect blockRectV;

@property (assign) float fScale;

@property (assign) float fWidth;
@property (assign) float fxLocation;
@property (assign) float fyLocation;

-(void)setupBlock;
-(id)initWithStartPrayer:(MyTime *)sTime andWithEndTime:(MyTime *)eTime;
-(id)initWithStartPrayer:(MyTime *)sTime andWithEndTime:(MyTime *)eTime andWithIndex:(int)index;

+(float)getYLocation:(MyTime *)curPrayerTime :(float) scale;

@end
