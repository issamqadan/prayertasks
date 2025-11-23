//
//  PrayerFactory.h
//  Prayer Tasks
//
//  Created by Issam Qadan on 10/16/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Prayer.h"

@protocol prayerCalculatedDelegate;

@interface PrayerFactory : NSObject<MKReverseGeocoderDelegate, CLLocationManagerDelegate>
{
    NSString *sCity;
    NSString *sTodayDate;
    NSString *sCountry;
    
    CLLocationManager *locationManager;
    NSMutableArray *prayerTimes;
    NSMutableArray *prayerLabel;
    NSMutableArray *prayerLabelA;
    id<prayerCalculatedDelegate> delegate;
    Prayer *prayer;
    
    NSDate *curDate;
    
    float _longitude;
    float _latitude;
    float _altitude;
    
    //NSZone _zone;
}

//@property (assign) NSZone _zone;

@property (assign) float _longitude;
@property (assign) float _latitude;
@property (assign) float _altitude;

@property (nonatomic, retain) NSString *sCity;
@property (nonatomic, retain) NSString *sTodayDate;
@property (nonatomic, retain) NSString *sCountry;

@property (nonatomic, retain) NSDate *curDate;

@property (nonatomic, retain) CLLocationManager *locationManager;
@property (nonatomic, retain) NSMutableArray *prayerTimes;
@property (nonatomic, retain) NSMutableArray *prayerLabel;
@property (nonatomic, retain) NSMutableArray *prayerLabelA;

@property (nonatomic, retain) Prayer *prayer;

@property (nonatomic, assign) id<prayerCalculatedDelegate> delegate;

//-(void)calcPrayers;

-(void)getPrayerTimes:(NSDate *)inDate;
-(void)refreshLocation;
-(id)initWithDate:(NSDate *)inDate;
-(void)calculateWithDate:(NSDate *)inDate;

-(void)calculateWithSavedLocation:(SavedSettings *)curSavedSettings;

-(double)detectDaylightSaving:(NSDate *)inDate;

+(NSMutableArray *)getPrayerTimesForADate:(NSDate *)inDate;

@end

@protocol prayerCalculatedDelegate
-(void)prayerIsCalculated:(PrayerFactory *)prayerFactory;
-(void)prayerIsUpdated:(PrayerFactory *)prayerFactory;
@end
