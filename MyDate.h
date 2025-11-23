//
//  MyDate.h
//  Prayer Tasks
//
//  Created by Issam S Qadan on 9/19/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface MyDate : NSObject
{
    int day;
    int month;
    int year;
    
    NSDate *curDate;
}

@property (assign) int day;
@property (assign) int month;
@property (assign) int year;

@property (retain, nonatomic) NSDate *curDate;

-(id)initWithDate:(NSDate *)inDate;
-(id)initWithDay:(int)inDay andWithMonth:(int)inMonth andWithYear:(int)inYear;

-(int)getYearDay;
-(int)numberOfDaysInAMonth;
-(int)numberOfDaysInAMonth:(int )curMonth;
-(int)numberOfDaysInAMonth:(int )curMonth:(int)curYear;

-(void)updateWithDate:(NSDate *)newDate;
-(void)gotoNextDay;
-(void)gotoPreviousDay;

-(void)setNewDate:(int)noOfDays;
-(void)setNumberDaysFromToday:(int)daysToAdd;

-(NSString *)toString;
-(BOOL)isSameDate:(MyDate *)anotherDate;

@end
