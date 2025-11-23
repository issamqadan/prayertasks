//
//  Location.h
//  Prayer Tasks
//
//  Created by Issam S Qadan on 9/19/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface Location : NSObject
{
    double latitude;
    double longitude;
    double timeZone;
    double height;
    
    NSString *name;
    
    NSString *cityName;
    NSString *countryName;
    NSString *stateName;
}

@property (assign) double latitude;
@property (assign) double longitude;
@property (assign) double timeZone;
@property (assign) double height;

@property (retain, nonatomic) NSString *cityName;
@property (retain, nonatomic) NSString *countryName;
@property (retain, nonatomic) NSString *stateName;

@property (retain, nonatomic) NSString *name;

-(NSArray *)getLocationInfo;
-(NSString *)getString:(float)num;
- (id)initName:(NSString *)locName WithLatitude:(double)inLat andLongitude:(double)inLong andtimeZone:(double)inTZ andHeight:(double)inHeight;
-(NSString *)toString;

@end
