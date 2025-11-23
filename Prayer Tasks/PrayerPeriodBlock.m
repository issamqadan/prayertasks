//
//  PrayerPeriodBlock.m
//  Prayer Tasks
//
//  Created by Issam Qadan on 10/25/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import "PrayerPeriodBlock.h"
#import "MyDate.h"

static float GC_MINIMUM_EVENT_HEIGHT=30.0f;

@implementation PrayerPeriodBlock
@synthesize _PeriodCaptionEE, eventID, curDate, startPeriod, endPeriod, height, blockRect, blockRectV, name, nameA, fxLocation, fyLocation, fWidth, fScale, _PeriodCaptionE, _PeriodCaptionA, _index;

-(void)dealloc
{
    [self.eventID release]; 
    [self.curDate release]; 
    [self.startPeriod release]; 
    [self.endPeriod release]; 
    [self.name release]; 
    [self.nameA release]; 
    [self._PeriodCaptionE release]; 
    [self._PeriodCaptionA release];
    [self._PeriodCaptionEE release];
    
    [super dealloc];
}

- (id)init
{
    self = [super init];
    if (self) 
    {
        
        
    }
    
    return self;
}

-(id)initWithStartPrayer:(MyTime *)sTime andWithEndTime:(MyTime *)eTime
{
    return [self initWithStartPrayer:sTime andWithEndTime:eTime andWithIndex:-1];
}

-(id)initWithStartPrayer:(MyTime *)sTime andWithEndTime:(MyTime *)eTime andWithIndex:(int)index
{
    self = [super init];
    if (self) 
    {
        self._PeriodCaptionE = [[NSMutableArray alloc] initWithObjects:@"Fajr", @"Dhuha", @"Thuhur", @"Asr", @"Maghrib", @"Isha", nil];
        self._PeriodCaptionEE = [[NSMutableArray alloc] initWithObjects:@"Dawn", @"Morning", @"Noon", @"Afternoon", @"Sunset", @"Night", nil];
        self._PeriodCaptionA = [[NSMutableArray alloc] initWithObjects:@"الفجر", @"الضحى", @"الظهر", @"العصر", @"المغرب", @"العشاء", nil];
        
        self.startPeriod = sTime;
        self.endPeriod = eTime;
        self._index = index;
    }
    
    return self;
}

-(void)setupBlock
{
    if (self._index!=-1)
    {
        NSArray *titles = [[Shared getPrayerTitles:self._index
                                                 :YES] componentsSeparatedByString:@":"];
        
        if ([titles count]>1)
        {
            self.nameA = [titles objectAtIndex:1];
        }
        else 
        {
            self.nameA = @"";
        }
        self.name = [titles objectAtIndex:0];
        //self.name = [self._PeriodCaptionEE objectAtIndex:self._index];//self.startPeriod.enPrayerLabel;
        //self.nameA = [self._PeriodCaptionA objectAtIndex:self._index];//self.startPeriod.arPrayerLabel;
    }
    NSDate *now = [NSDate date];
    MyDate *nowMyDate = [[MyDate alloc] initWithDate:self.curDate];
    MyTime *midNight = [[MyTime alloc] initWithHour:23 andWithMinutes:59 andWithSeconds:59];
    
    if (![self.startPeriod.onMyDate isSameDate:self.endPeriod.onMyDate])
    {
        if ([self.startPeriod.onMyDate isSameDate:nowMyDate])
        {
            self.endPeriod = midNight;
        }
        else if ([self.endPeriod.onMyDate isSameDate:nowMyDate])
        {
            //int hourDiff = self.endPeriod.hour - midNight.hour;
            //int minDiff = self.endPeriod.minute - self.startPeriod.minute;
            
            //self.endPeriod.hour = self.endPeriod.hour - hourDiff;
            //self.endPeriod.minute = self.endPeriod.minute - minDiff;
            
            self.startPeriod = [[MyTime alloc] initWithHour:0 andWithMinutes:0 andWithSeconds:0];
            
        }
        else
        {
            
        }
    }
    
    float yLoc1 = [PrayerPeriodBlock getYLocation :self.startPeriod : self.fScale];
    float yLoc2 =  [PrayerPeriodBlock getYLocation :self.endPeriod : self.fScale]; 
    
    float _fHeight = yLoc2 - yLoc1;
    self.height = _fHeight>=GC_MINIMUM_EVENT_HEIGHT?_fHeight:GC_MINIMUM_EVENT_HEIGHT;
    
    self.blockRect = CGRectMake(self.fxLocation, yLoc1, self.fWidth, self.height);
    self.blockRectV = CGRectMake(self.fyLocation-self.height/2, yLoc1+fxLocation, self.height, self.fWidth);
}

+(float)getYLocation:(MyTime *)curPrayerTime :(float) scale
{
    return (curPrayerTime.hour * 60 * scale) + (curPrayerTime.minute * scale);
}

@end
