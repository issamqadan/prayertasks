//
//  Calculation.m
//  Prayer Tasks
//
//  Created by Issam S Qadan on 9/19/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "Calculation.h"

@implementation Calculation

@synthesize _calculationDate, locInfo, prayerTimesArray, fajrTime, shoruqTime, thuhrTime, asrTime, maghribTime, ishaTime, _z, _vd, _u, _w, _vn, _dls, midNight, lastThirdOfNight, bMidNightMode;

- (id)init
{
    self = [super init];
    if (self) 
    {
        // Initialization code here.
    }
    
    return self;
}

+ (int)dayOfYear:(NSDate *)date
{
    NSCalendar *gregorian = [[NSCalendar alloc] initWithCalendarIdentifier:NSGregorianCalendar];
    int dayOfYear = [gregorian ordinalityOfUnit:NSDayCalendarUnit inUnit:NSYearCalendarUnit forDate:date];
    [gregorian release];
    return dayOfYear;
}


+ (double)rad2deg:(double)n
{
    return n * (180.0 / M_PI);
}


+ (double)deg2rad:(double)n
{
    return n * (M_PI / 180.0);
}


+ (int)sign:(double)n
{
    return fabs(n)/n;
}


+ (double)acot:(double)n
{
    return atan(1.0 / n);
}

+ (NSDate *)hoursToTime:(double)n : (NSDate *)calcDate
{
    int hour = floor(n);
    int minute = floor((n - hour) * 60);
    
    NSCalendar *gregorian = [[NSCalendar alloc] initWithCalendarIdentifier:NSGregorianCalendar];
    
    unsigned unitFlags = NSYearCalendarUnit | NSMonthCalendarUnit | NSDayCalendarUnit;
    NSDateComponents *comps = [gregorian components:unitFlags fromDate:calcDate];
    
    [comps setHour:hour];
    [comps setMinute:minute];
    
    NSDate *date = [gregorian dateFromComponents:comps];
    [gregorian release];
    
    return date;
}

/*
 MyTime[] performCalculation(double longitude,
 double latitude, double timeZone, double height, double gd, double gn,
 MyDate day, bool dls)
 */

-(id)initWithLocation:(Location *)location andWithCalculationMethod:(CalculationMethod *)calcMethod andWithMadhab:(int)madhab andWithMyDate :(MyDate *)day andWithDaylightSaving:(BOOL)dls
{
    self._calculationDate = day;
    
    double longitude = location.longitude;
    double latitude = location.latitude;
    double timeZone = location.timeZone;
    double height = location.height;
    double gd =  calcMethod.fajrAngle;
    double gn = calcMethod.ishaAngle;
    
    //NSDate *curDate = [day curDate];
    
    if (latitude == 0) latitude = 1;
    
    double d, t, r, g, beta; //z, u, vd, vn, w;
    //int Sh = 1;
    int J = [day getYearDay];
  
    beta = (2 * M_PI * J) / 365;
    
    d = (180 / M_PI)* (0.006918 
                       - 0.399912 * cos(beta) 
                       + 0.070257 * sin(beta)
                       - 0.006758 * cos(2 * beta) 
                       + 0.000907 * sin(2 * beta)
                       - 0.002697 * cos(3 * beta) 
                       + 0.001480 * sin(3 * beta));
    
    t = 229.18 * (0.000075 + 0.001868 * cos(beta) 
                  - 0.032077* sin(beta) 
                  - 0.014615 * cos(2 * beta) 
                  - 0.040849 * sin(2 * beta));
    
    r = 15 * timeZone;
    
    g = 18;
 
    
    self._z = 12 + (r - longitude) / 15 - t / 60; // duhr
    
    /*self._u = 180/ (15 * M_PI)* acos((sin((-0.833 - 0.0347 * [Calculation sign:(int)height]* sqrt(height * [Calculation sign:(int)height])))* M_PI / 180) - sin(d * M_PI / 180)* sin(latitude * M_PI / 180))/(cos(d * M_PI / 180) * cos(latitude * M_PI/ 180));*/
    
    // maghrib calculation
    double xu = sin([Calculation deg2rad:(-0.8333 - 0.0347
                                          * [Calculation sign:height]
                                          * sqrt(fabs(height)))]
                    - sin([Calculation deg2rad:d])
                    * sin([Calculation deg2rad:latitude]))
    / (cos([Calculation deg2rad:d])
       * cos([Calculation deg2rad:latitude]));
    
    if (xu >= -1 && xu <= 1) {
        self._u = [Calculation rad2deg:(1/15.0 * acos(xu))];
    } else {
        //invalid location
        return nil;
    }
    
    // fajr calculation
    double xvd = (-sin([Calculation deg2rad:gd]) - sin([Calculation deg2rad:d]) * sin([Calculation deg2rad:latitude]))
    / (cos([Calculation deg2rad:d]) * cos([Calculation deg2rad:latitude]));
    
    if(xvd <= -1 || xvd >= 1) {
        //validFajrTime = NO;
        xvd = (xvd/fabs(xvd)) * 0.999999;
    }
    
    self._vd = [Calculation rad2deg:1/15.0 * acos(xvd)];

    
    /*self._vd = 180/ (15 * M_PI)* acos((-1 * sin(gd * M_PI / 180) - sin(d* M_PI / 180)* sin(latitude * M_PI / 180))/ (cos(d * M_PI / 180) * cos(latitude * M_PI/ 180)));*/
    
    // isha calculation
    double xvn = (-sin([Calculation deg2rad:gn]) - sin([Calculation deg2rad:d]) * sin([Calculation deg2rad:latitude]))
    / (cos([Calculation deg2rad:d]) * cos([Calculation deg2rad:latitude]));
    
    if(xvn <= -1 || xvn >= 1) 
    {
        //validIshaTime = NO;
        xvn = (xvn/fabs(xvn)) * 0.999999;
    }
    
    self._vn = [Calculation rad2deg:1/15.0 * acos(xvn)];
    
    
    /*self._vn = 180/ (15 * M_PI)* acos((-1 * sin(gn * M_PI / 180) - sin(d* M_PI / 180)* sin(latitude * M_PI / 180))/ (cos(d * M_PI / 180) * cos(latitude * M_PI/ 180)));*/
    
    /*self._w = 180/ (15 * M_PI)* acos((sin(atan(1 / (Sh + tan(abs(latitude - d)* M_PI / 180)))) - sin(d * M_PI / 180)* sin(latitude * M_PI / 180))/ (cos(d * M_PI / 180) * cos(latitude * M_PI/ 180)));*/
    
    // asr calculation
    double rad_d = [Calculation deg2rad:d];
    double rad_lat = [Calculation deg2rad:latitude];
    
    self._w  = [Calculation rad2deg:(
                                     1/15.0 * acos(
                                                   (
                                                    sin(
                                                        [Calculation acot:(
                                                                           madhab + tan(
                                                                                        fabs(rad_lat - rad_d)
                                                                                        )
                                                                           )]
                                                        ) - sin(rad_d) * sin(rad_lat)
                                                    ) /    
                                                   ( cos(rad_d) * cos(rad_lat) )
                                                   )
                                     )];
    
    [self setPrayerTimesValues:calcMethod.methodIndex];
    
    if (dls || [Shared getSettings].dlsState==1)
    {
        for (int i = 0; i < [prayerTimesArray count]; ++i)
        {
            MyTime *curTime = [prayerTimesArray objectAtIndex:i];
            int curHour = curTime.hour;
            curTime.hour = curHour + 1;
            [prayerTimesArray replaceObjectAtIndex:i withObject:curTime];
        }
    }
    
    [self assignPrayerTimes];
    
    self.locInfo = [location toString];
    
    return (self);
    
}

-(void)setPrayerTimesValues:(int)method
{
    prayerTimesArray = [[NSMutableArray alloc] initWithCapacity:6];
    [prayerTimesArray addObject:[[MyTime alloc] initWithHour:(self._z - self._vd)]];            // fajr
    [prayerTimesArray addObject:[[MyTime alloc] initWithHour:(self._z - self._u)]];             // sunrise
    [prayerTimesArray addObject:[[MyTime alloc] initWithHour:(self._z)]];                       // noon
    [prayerTimesArray addObject:[[MyTime alloc] initWithHour:(self._z + self._w)]];             // asr
    [prayerTimesArray addObject:[[MyTime alloc] initWithHour:(self._z + self._u)]];             // magrib
    //[prayerTimesArray addObject:[[MyTime alloc] initWithHour:(self._z + self._vn)]];            // isha
    
    //if(method == 4 || method == 5)
    //{
        //IshaTime = [PrayerTimes hoursToTime: z + u + 1.5 : calcDate];
    //    [prayerTimesArray addObject:[[MyTime alloc] initWithHour:(self._z + self._u + 1.5)]];
    //}
    
    MyTime *_ishaTime = nil;
    if (method == 5 || method==6)
    {
        _ishaTime = [[MyTime alloc] initWithHour:(self._z + self._u + 1.5)];
        //[prayerTimesArray addObject:;
    }
    else
    {
        _ishaTime = [[MyTime alloc] initWithHour:(self._z + self._vn)];
        //[prayerTimesArray addObject:[[MyTime alloc] initWithHour:(self._z + self._vn)]];
        //IshaTime = [PrayerTimes hoursToTime: z + vn : calcDate];
    }
    [prayerTimesArray addObject:_ishaTime];
    [prayerTimesArray addObject:_ishaTime];
    
    for (MyTime *_curTime in self.prayerTimesArray)
    {
        _curTime.calcuationDate = self._calculationDate;
    }
}

-(void)assignPrayerTimes
{
    self.fajrTime = [prayerTimesArray objectAtIndex:0];
    self.shoruqTime = [prayerTimesArray objectAtIndex:1];
    self.thuhrTime = [prayerTimesArray objectAtIndex:2];
    self.asrTime = [prayerTimesArray objectAtIndex:3];
    self.maghribTime = [prayerTimesArray objectAtIndex:4];
    self.ishaTime = [prayerTimesArray objectAtIndex:5];    
}


-(NSString *)toString
{
    NSString *calcStr = [NSString stringWithFormat:@"%@\nFajr=%@\nShorooq=%@\nDohor=%@\nAser=%@\nMagrib=%@\nIsha=%@", self.locInfo,
                         [self.fajrTime toString], [self.shoruqTime toString], [self.thuhrTime toString], [self.asrTime toString], 
                         [self.maghribTime toString], [self.ishaTime toString]];
    return  calcStr;
    
}

@end
