//
//  PrayerFactory.m
//  Prayer Tasks
//
//  Created by Issam Qadan on 10/16/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import "PrayerFactory.h"

#import "Calculation.h"
#import "CalculationMethod.h"
#import "MyTime.h"
#import "MyDate.h"
#import "Location.h"
#import "Prayer.h"

@interface PrayerFactory()
-(void)calcPrayers;
@end

@implementation PrayerFactory

@synthesize _longitude, _latitude, _altitude, curDate, delegate, prayer, sCity, sTodayDate, sCountry, locationManager, prayerTimes, prayerLabel, prayerLabelA;

- (id)init
{
    self = [super init];
    if (self) 
    {
        // Initialization code here.
        self.prayerLabel = [Shared PrayerTimesLabelArabicEnglish];//[[NSMutableArray alloc] initWithObjects:@"Fajr", @"Shuruq", @"Thuhur", @"Asr", @"Maghrib", @"Isha", nil];
        
        self.prayerLabelA = [Shared PrayerTimesLabelArabic];//[[NSMutableArray alloc] initWithObjects:@"الفجر", @"الشروق", @"الظهر", @"العصر", @"المغرب", @"العشاء", nil];
        
        
    }
    
    return self;
}

-(id)initWithDate:(NSDate *)inDate
{
    self.curDate = inDate;
    return [self init];
}



+(NSMutableArray *)getPrayerTimesForADate:(NSDate *)inDate
{
    PrayerFactory *_pf = [[PrayerFactory alloc] initWithDate:inDate];
    
    SavedSettings *_curSavedSettings = [Shared getSettings];
    
    _pf.sCountry = _curSavedSettings._country;
    _pf.sCity = _curSavedSettings._cityName;
    _pf._latitude = _curSavedSettings._latitude;
    _pf._longitude = _curSavedSettings._longituade;
    _pf._altitude = _curSavedSettings._altitude; 
    
    [_pf calcPrayers];
    return _pf.prayerTimes;
}

-(void)calculateWithSavedLocation:(SavedSettings *)curSavedSettings
{
    self.sCountry = curSavedSettings._country;
    self.sCity = curSavedSettings._cityName;
    self._latitude = curSavedSettings._latitude;
    self._longitude = curSavedSettings._longituade;
    self._altitude = curSavedSettings._altitude;
    
    [self calcPrayers];
    [self.delegate prayerIsCalculated:self];
    
}

-(void)refreshLocation
{
    self.locationManager = [[CLLocationManager alloc] init];
    self.locationManager.distanceFilter = kCLDistanceFilterNone; // whenever we move
    self.locationManager.desiredAccuracy = kCLLocationAccuracyBest; // 100 m
    self.locationManager.delegate = self;
    
    [self.locationManager startUpdatingLocation];
}

-(void)getPrayerTimes:(NSDate *)inDate
{
    self.curDate = inDate;
    [self calcPrayers];
}

-(void)calculateWithDate:(NSDate *)inDate
{
    self.curDate = inDate;
    [self calcPrayers];
    //[self.delegate prayerIsCalculated:self];
    [self.delegate prayerIsUpdated:self];
}


// this delegate is called when the app successfully finds your current location
- (void)locationManager:(CLLocationManager *)manager didUpdateToLocation:(CLLocation *)newLocation fromLocation:(CLLocation *)oldLocation 
{
    // this creates a MKReverseGeocoder to find a placemark using the found coordinates
    MKReverseGeocoder *geoCoder = [[MKReverseGeocoder alloc] initWithCoordinate:newLocation.coordinate];
    geoCoder.delegate = self;
    [geoCoder start];
}

// this delegate method is called if an error occurs in locating your current location
- (void)locationManager:(CLLocationManager *)manager didFailWithError:(NSError *)error 
{
    NSLog(@"locationManager:%@ didFailWithError:%@", manager, error);
}
// this delegate is called when the reverseGeocoder finds a placemark
- (void)reverseGeocoder:(MKReverseGeocoder *)geocoder didFindPlacemark:(MKPlacemark *)placemark
{
    MKPlacemark * myPlacemark = placemark;
    // with the placemark you can now retrieve the city name
    NSString *city = [myPlacemark.addressDictionary objectForKey:(NSString*) kABPersonAddressCityKey];
    NSString *state = [myPlacemark.addressDictionary objectForKey:(NSString*) kABPersonAddressStateKey];
    NSString *country = [myPlacemark.addressDictionary objectForKey:(NSString*) kABPersonAddressCountryKey];
    
    self.sCountry = [myPlacemark.addressDictionary objectForKey:(NSString*) kABPersonAddressCountryCodeKey];
    
    self._latitude =  self.locationManager.location.coordinate.latitude;
    self._longitude =  self.locationManager.location.coordinate.longitude;
    self._altitude = self.locationManager.location.altitude;
    //self._zone = self.locationManager.location.zone;
    
    
	NSLog(@"%@",city);
    self.sCity = [NSString stringWithFormat:@"%@, %@\n%@", city, state, country];
    [self.locationManager stopUpdatingLocation];
    [self calcPrayers];
    [self.delegate prayerIsCalculated:self];
    NSLog(@"Location is found and prayer prayerIsCalculated delegate is called");
}

// this delegate is called when the reversegeocoder fails to find a placemark
- (void)reverseGeocoder:(MKReverseGeocoder *)geocoder didFailWithError:(NSError *)error
{
    NSLog(@"reverseGeocoder:%@ didFailWithError:%@", geocoder, error);
}

// detect daylight saving in a given date
-(double)detectDaylightSaving:(NSDate *)inDate 
{
    //NSDate *actualDate = [inDate dateBySubtractingDays:1];
	NSTimeZone *timeZone = [NSTimeZone localTimeZone];
	double hoursDiff = [timeZone daylightSavingTimeOffsetForDate:[[inDate dateAtStartOfDay] dateByAddingDays:1]];
	return hoursDiff;
}

-(void)calcPrayers
{
    //NSString *tmpStr = self.lblTodayDate.text;
    //self.sTodayDate = @"Calculating ...";
    
    //[self.locationManager startUpdatingLocation];
    //MyDate *curDate = [[MyDate alloc] initWithDay:20 andWithMonth:9 andWithYear:2011];
    
    NSDate *dateToCalcute = self.curDate==nil?[NSDate date]:self.curDate;
    
    MyDate *curMyDate = [[MyDate alloc] initWithDate:dateToCalcute];
    
    float timezoneValue;
    
    [NSTimeZone resetSystemTimeZone];
    timezoneValue = ((float)[[NSTimeZone systemTimeZone] secondsFromGMT])/3600;
    double dlDiff = [self detectDaylightSaving:dateToCalcute];
    double dlDiffForToday = [self detectDaylightSaving:[[NSDate date] dateAtStartOfDay]];
    
    NSLog(@"****** Today = %@ Caluclation Date = %@ DLDiff = %f timezoneValue = %f DLDiffForToday=%f", [[NSDate date] dateAtStartOfDay], dateToCalcute, dlDiff, timezoneValue, dlDiffForToday);
    
    if ([Shared getSettings].dlsState!=2)
    {
        if (dlDiffForToday==0 && dlDiff!=0)         // today's date is not with DLS but you are looking at date with DLS
        {
            timezoneValue++;
        }
        else if (dlDiffForToday!=0 && dlDiff==0)    // today is not DLS but looking at date with DLS
        {
            timezoneValue--;
        }
        else                                        // looking at date same as today's
        {
            // do absolutly nothing
        }
    }
    
    
        /*
     if (bIsDLS) 
     timezoneValue--;
     */
    
    Location *loc = [[Location alloc] initName:self.sCity
                                  WithLatitude:self._latitude 
                                  andLongitude:self._longitude 
                                   andtimeZone:timezoneValue 
                                     andHeight:self._altitude];
    
    NSLog(@"Country code = %@", self.sCountry);
    
    int iCMethod = [CalculationMethod getCalMethodIndexWithCountryCode:self.sCountry];
    SavedSettings *_settings = [Shared getSettings];
    if (_settings._notAutopickCalcMethod)
    {
        iCMethod = _settings._calculationMethod;
    }
    
    //NSMutableArray *cms = [CalculationMethod getCalculationMethods];
    
    /*Calculation *calc = [[Calculation alloc] initWithLocation:loc 
     andWithCalculationMethod:[cms objectAtIndex:1] 
     andWithMadhab:1
     andWithMyDate:curDate 
     andWithDaylightSaving:NO];
     
     prayerTimes = calc.prayerTimesArray;*/
    self.sTodayDate =[curMyDate toString];
    
    int _mathab=1;
    
    if ([Shared getSettings]._mathhab!=0)
    {
        _mathab = [Shared getSettings]._mathhab;
    }
    
    self.prayer = [[Prayer alloc] initWithLocation:loc 
                                     andWithMyDate:dateToCalcute 
                                    andWithMathhab:_mathab
                                 andWithCalcMethod:iCMethod 
                                        andWithDLS:NO];
    
    self.prayerTimes = self.prayer.times;
    
    for (MyTime *curPTime in self.prayerTimes)
    {
        int curIndex = [self.prayerTimes indexOfObject:curPTime];
        if (curIndex<[self.prayerLabel count])
        {
            curPTime.arPrayerLabel = [self.prayerLabelA objectAtIndex:curIndex];
            curPTime.enPrayerLabel = [self.prayerLabel objectAtIndex:curIndex];
        }
    }
}


@end
