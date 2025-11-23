//
//  Location.m
//  Prayer Tasks
//
//  Created by Issam S Qadan on 9/19/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "Location.h"

@implementation Location

// NSMutableArray *ptimes = [pt getDatePrayerTimes:2011 andMonth:9 andDay:18 andLatitude:45.50 andLongitude:-122.69 andtimeZone:-8];

static double DEFAULT_LAT = 45.50;
static double DEFAULT_LONG = -122.69;
static double DEFAULT_TZ = -8.0;
static NSString *DEFAULT_NAME = @"Default";

@synthesize latitude, longitude, timeZone, height, name, cityName, countryName, stateName;

- (id)init
{
    self = [super init];
    if (self) 
    {
        self.latitude = DEFAULT_LAT;
        self.longitude = DEFAULT_LONG;
        self.timeZone = DEFAULT_TZ;
        self.name = DEFAULT_NAME;
        self.height = 1;
        // Initialization code here.
    }
    
    return self;
}

- (id)initName:(NSString *)locName WithLatitude:(double)inLat andLongitude:(double)inLong andtimeZone:(double)inTZ andHeight:(double)inHeight
{
    self = [super init];
    if (self) 
    {
        self.latitude = inLat;
        self.longitude = inLong;
        self.timeZone = inTZ;
        self.name =locName;
        self.height = inHeight;
        
        if (inHeight == 0) 
            self.height = 1;
        else
            self.height = inHeight;
        // Initialization code here.
    }
    
    return self;
}

-(NSString *)getString:(float)num
{
    return [NSString stringWithFormat:@"%f", num];
    
}

-(NSArray *)getLocationInfo
{
    NSArray *infoArr = [[[NSArray alloc] initWithObjects:[NSString stringWithFormat:@"%@", self.name], 
                         [NSString stringWithFormat:@"Longitude:%@", [self getString:self.longitude]], 
                         [NSString stringWithFormat:@"Latitude:%@", [self getString:self.latitude]], 
                         [NSString stringWithFormat:@"Altitude:%@", [self getString:self.height]], 
                         [NSString stringWithFormat:@"TimeZone:%@", [self getString:self.timeZone]],
                         nil] autorelease];
    return infoArr;
}

-(NSString *)toString
{
    NSString *str = [NSString stringWithFormat:@"%@\nLong=%f Lat=%f Alt=%f", self.name, self.longitude, self.latitude, self.height];
    
    return str;
}

@end
