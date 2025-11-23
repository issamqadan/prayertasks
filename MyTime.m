//
//  MyTime.m
//  Prayer Tasks
//
//  Created by Issam S Qadan on 9/19/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "MyTime.h"

@implementation MyTime

@synthesize hour, minute, second, curDate, enPrayerLabel, arPrayerLabel, onMyDate, calcuationDate;

- (id)init
{
    self = [super init];
    if (self) {
        // Initialization code here.
    }
    
    return self;
}

-(id)initWithNSDate:(NSDate *)time
{
    self.curDate = time;
    
    NSCalendar *calendar= [[NSCalendar alloc] initWithCalendarIdentifier:NSGregorianCalendar];
    NSCalendarUnit unitFlags = NSYearCalendarUnit | NSMonthCalendarUnit | NSDayCalendarUnit | NSHourCalendarUnit | NSMinuteCalendarUnit | NSSecondCalendarUnit;
    NSDateComponents *dateComponents = [calendar components:unitFlags fromDate:self.curDate];
    
    return [self initWithHour:[dateComponents hour] andWithMinutes:[dateComponents minute] andWithSeconds:[dateComponents second]];
}

- (id)initWithHour:(int)iHour andWithMinutes:(int)iMinutes andWithSeconds:(int)iSeconds
{
    self = [super init];
    if (self) 
    {
        // Initialization code here.
        self.hour = iHour;
        self.minute = iMinutes;
        self.second = iSeconds;
    }
    
    return self;
}

+(id)addHour:(MyTime *)mTime :(int)iHour andAddMinutes:(int)iMinutes
{
    MyTime *newTime = [[MyTime alloc] initWithHour:mTime.hour andWithMinutes:mTime.minute andWithSeconds:mTime.second];
    newTime.hour +=iHour;
    newTime.minute += iMinutes;
    
    return newTime;
}

+(NSString *)addZero:(int)input
{
    if (input <10)
    {
        return [NSString stringWithFormat:@"0%i", input];
    }
    else
    {
        return [NSString stringWithFormat:@"%i", input];
    }
}

-(id)initWithHour:(double)dHour
{
    self = [super init];
    
    //double Hour = dHour;
    if (self) 
    {
        // Initialization code here
        /*self.hour = floor(Hour);//(int)Hour;
        Hour -= self.hour;
        Hour *= 60;
        self.minute = floor(Hour);//(int)Hour;
        Hour -= self.minute;
        Hour *= 60;
        self.second = floor(Hour);//(int)Hour;*/
        
        self.hour = floor(dHour);
        self.minute = floor((dHour - hour) * 60);
    }
    
    return self;
}

-(NSDate *)getNSDate
{
    NSDateComponents *comps = [[[NSDateComponents alloc] init] autorelease];
    [comps setDay:self.calcuationDate.day];
    [comps setMonth:self.calcuationDate.month];
    [comps setYear:self.calcuationDate.year];
    [comps setHour:self.hour];
    [comps setMinute:self.minute];
    
    return [[NSCalendar currentCalendar] dateFromComponents:comps];
}

-(NSString *)toString:(BOOL)showAMPM 
{
 
    return [self toString:showAMPM:NO];
}

-(NSString *)toString:(BOOL)showAMPM:(BOOL)showLong
{
    NSString *hourStr = @"";
    BOOL PM = self.hour>=12;
    
    if (self.hour>12)
    {
        hourStr = [NSString stringWithFormat:@"%i", self.hour -12];
    }else if(0==self.hour){
        hourStr = @"12";
    }else{
        hourStr = [NSString stringWithFormat:@"%i", self.hour];
    }
    
    /*if ([hourStr length]==1)
    {
        hourStr = [NSString stringWithFormat:@"0%@", hourStr];
    }*/
    
    NSString *space=showLong?@" ":@"";
        
    NSString *str = [NSString stringWithFormat:@"%@%@:%@%@", [MyTime addZero:[hourStr intValue]], space, space, [MyTime addZero:self.minute]];
    
    if (showAMPM)
    {
        str = [NSString stringWithFormat:@"%@ %@", str,  PM?@"pm":@"am"];
    }
    
    return  str; 
}

-(NSString *)toString
{
    return [self toString:YES];
    
}

@end
