//
//  Prayer.m
//  Prayer Tasks
//
//  Created by Issam S Qadan on 9/30/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "Prayer.h"

#import "MyDate.h"

@implementation Prayer

@synthesize calc, namesEnglish, namesArabic, times, timesDayView, location, curDate, calcMethod, DLS, mathhab;

- (id)init
{
    self = [super init];
    if (self) 
    {
        // Initialization code here.
        self.namesEnglish = [Shared PrayerTimesLabelEnglish];//[[NSMutableArray alloc] initWithObjects:@"Fajr", @"Shuruq", @"Thuhur", @"Asr", @"Maghrib", @"Isha", nil];
        
        self.namesArabic = [Shared PrayerTimesLabelArabic];//[[NSMutableArray alloc] initWithObjects:@"الفجر", @"الشروق", @"الظهر", @"العصر", @"المغرب", @"العشاء", nil];
        self.timesDayView = [[NSMutableArray alloc] initWithCapacity:24];
    }
    
    return self;
}

-(id)initWithAutoLocation: (Location *)mauQu andWithMyDate:(NSDate *)tareekh andWithMathhab:(int) inMathhab andWithDLS:(BOOL)dls
{
    
    
}

-(id)initWithLocation: (Location *)mauQu andWithMyDate:(NSDate *)tareekh andWithMathhab:(int) inMathhab andWithCalcMethod:(int)cm andWithDLS:(BOOL)dls
{
    self = [self init];
    
    if (self) 
    {
        self.location = mauQu;
        self.curDate = tareekh;
        self.calcMethod = cm;
        self.DLS = dls;
        self.mathhab = inMathhab;
        
        [self calculate];
    }
    
    return self;
}

-(void)calculate
{
    
    MyDate *mydat = [[MyDate alloc] initWithDate:self.curDate];
    
    self.calc = [[Calculation alloc] initWithLocation:self.location 
                                     andWithCalculationMethod:[[CalculationMethod getCalculationMethods] objectAtIndex:self.calcMethod] 
                                                andWithMadhab: self.mathhab 
                                                andWithMyDate:mydat 
                                        andWithDaylightSaving:self.DLS ];
    self.times = self.calc.prayerTimesArray;
    
    int _index=0;
    
    MyTime *curTime = [times objectAtIndex:_index];
    
    for (int i=0; i<24;i++)
    {
        if (curTime.hour==i && _index<6) // prayer hours
        {
            [self.timesDayView addObject:[NSString stringWithFormat:@"%i::%i::%i", curTime.hour, curTime.minute, _index]];
            //_index++;
            curTime = [self.times objectAtIndex:_index];
            _index++;
        }
        else
        {
            if (_index==0 || _index>5 || _index==2)
            {
                [self.timesDayView addObject:[NSString stringWithFormat:@"%i::-1::-1", curTime.hour]]; // before fajr and after isha until mid night
            }
            else
            {
                [self.timesDayView addObject:[NSString stringWithFormat:@"%i::-1::%i", curTime.hour, _index]]; // between prayers
            }
        }
    }
}

@end
