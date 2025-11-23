//
//  Calculation.h
//  Prayer Tasks
//
//  Created by Issam S Qadan on 9/19/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//
#import "MyDate.h"
#import "MyTime.h"
#import "Location.h"
#import "CalculationMethod.h"

#import <Foundation/Foundation.h>

@interface Calculation : NSObject
{
    NSMutableArray *prayerTimesArray;
    
    MyTime *fajrTime;
    MyTime *shoruqTime;
    MyTime *thuhrTime;
    MyTime *asrTime;
    MyTime *maghribTime;
    MyTime *ishaTime;
    MyTime *midNight;
    MyTime *lastThirdOfNight;
    
    BOOL *bMidNightMode;
    
    double _z;
    double _vd; 
    double _u;
    double _w;
    double _vn;
    
    BOOL _dls;
    
    NSString *locInfo;
    
    MyDate *_calculationDate;
    
    
}


@property (retain, nonatomic) NSMutableArray *prayerTimesArray;

@property (retain, nonatomic) MyDate *_calculationDate;

@property (retain, nonatomic) NSString *locInfo;

@property (retain, nonatomic) MyTime *fajrTime;
@property (retain, nonatomic) MyTime *shoruqTime;
@property (retain, nonatomic) MyTime *thuhrTime;
@property (retain, nonatomic) MyTime *asrTime;
@property (retain, nonatomic) MyTime *maghribTime;
@property (retain, nonatomic) MyTime *ishaTime;

@property (retain, nonatomic) MyTime *midNight;
@property (retain, nonatomic) MyTime *lastThirdOfNight;

@property (assign) BOOL *bMidNightMode;

@property (assign) double _z;
@property (assign) double _vd; 
@property (assign) double _u;
@property (assign) double _w;
@property (assign) double _vn;

@property (assign) BOOL _dls;

-(id)initWithLocation:(Location *)location andWithCalculationMethod:(CalculationMethod *)calcMethod andWithMadhab:(int)madhab andWithMyDate :(MyDate *)day andWithDaylightSaving:(BOOL)dls;
+ (int)sign:(double)n;
-(void)setPrayerTimesValues:(int)method;
-(void)assignPrayerTimes;
-(NSString *)toString;

@end
