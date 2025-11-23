//
//  MyDate.m
//  Prayer Tasks
//
//  Created by Issam S Qadan on 9/19/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "MyDate.h"

#define D_MINUTE	60
#define D_HOUR		3600
#define D_DAY		86400
#define D_WEEK		604800
#define D_YEAR		31556926

@implementation MyDate

@synthesize day, month, year, curDate;

- (id)init
{
    self = [super init];
    if (self) {
        // Initialization code here.
    }
    
    return self;
}

-(id)initWithDate:(NSDate *)inDate
{
    self.curDate = inDate;
    NSDateComponents *components = [[NSCalendar currentCalendar] components:NSDayCalendarUnit | NSMonthCalendarUnit | NSYearCalendarUnit fromDate:self.curDate];
       
    return [self initWithDay:[components day] andWithMonth:[components month] andWithYear:[components year]];

}

-(void)updateWithDate:(NSDate *)newDate
{
    self = [self initWithDate:newDate];
}

-(void)gotoNextDay
{
    [self setNumberDaysFromToday:1];
}

-(void)gotoPreviousDay
{
   [self setNumberDaysFromToday:-1]; 
}

-(BOOL)isSameDate:(MyDate *)anotherDate
{
   return  anotherDate.day==self.day && anotherDate.month == self.month && anotherDate.year==self.year;
}

-(void)setNewDate:(int)noOfDays
{
    NSDate *now = self.curDate;
    NSDate *newDate1 = [now addTimeInterval:60*60*24*noOfDays];
   
    self = [self initWithDate:newDate1];
}

-(void)setNumberDaysFromToday:(int)daysToAdd
{
    NSDate *now = self.curDate;
    
    // set up date components
    NSDateComponents *components = [[[NSDateComponents alloc] init] autorelease];
    [components setDay:daysToAdd];
    
    // create a calendar
    NSCalendar *gregorian = [[[NSCalendar alloc] initWithCalendarIdentifier:NSGregorianCalendar] autorelease];
    
    NSDate *newDate2 = [gregorian dateByAddingComponents:components toDate:now options:0];
    NSLog(@"Clean: %@", newDate2);
    
    self = [self initWithDate:newDate2];
}


-(id)initWithDay:(int)inDay andWithMonth:(int)inMonth andWithYear:(int)inYear
{
    self = [super init];
    if (self) 
    {
        // Initialization code here.
        self.month = inMonth;
        self.day = inDay;
        self.year = inYear;
        
        NSCalendar* cal = [NSCalendar currentCalendar];
        NSDateComponents* comps = [[[NSDateComponents alloc] init] autorelease];
        
        [comps setYear:self.year];
        [comps setMonth:self.month];
        [comps setDay:self.day];
        
        self.curDate = [cal dateFromComponents:comps];
    }
    
    return self;
    
}

-(int)numberOfDaysInAMonth
{
    return[self numberOfDaysInAMonth:self.month:self.year];
}

-(int)numberOfDaysInAMonth:(int )curMonth
{
    return [self numberOfDaysInAMonth:curMonth:self.year];
}

-(int)numberOfDaysInAMonth:(int )curMonth:(int)curYear
{
    NSCalendar* cal = [NSCalendar currentCalendar];
    NSDateComponents* comps = [[[NSDateComponents alloc] init] autorelease];
    
    // Set your month here
    [comps setMonth:curMonth];
    [comps setYear:curYear];
    
    NSRange range = [cal rangeOfUnit:NSDayCalendarUnit
                              inUnit:NSMonthCalendarUnit
                             forDate:[cal dateFromComponents:comps]];
    return range.length;
}

-(int)getYearDay
{
    int days = 0;
    
    for (int i = 1; i < month; ++i)
    {
        int numberOfDaysInMonth = [self numberOfDaysInAMonth:i:self.year];
        //NSLog(@"Number of days in %i is %i", i, numberOfDaysInMonth);
        days += numberOfDaysInMonth;
    }
    
    days += day;
    return days;
}

-(NSString *)toString
{
    NSString *str = [NSString stringWithFormat:@"%i-%i-%i", self.year, self.month, self.day];
    return str;
}

+(id)initWithAddDate:(MyDate *)curDate withNoOfDays:(int)noOfDays
{
    NSDate *curNSDate = curDate.curDate;
    
}

@end
