//
//  DateNavigationController.h
//  Prayer Tasks
//
//  Created by Issam Qadan on 10/26/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "MyDate.h"

@protocol navigateDateDelegate; 

@interface DateNavigationController : UIViewController
{
    UIButton *btnDateTypeToogle;
    UIButton *btnNext;
    UIButton *btnPrev;
    NSDate *curDate;
    MyDate *curMyDate;
    id<navigateDateDelegate> delegate;
    NSArray *daysOfTheWeek;
    NSArray *monthsOfTheYear;
    
    NSArray *hMonthsOfTheYear;
    NSArray *hMonthsOfTheYearArabic;
    NSArray *m_hijriDate;
    
    //DateNavigationController *DateNav;
    
}

@property (retain, nonatomic)UIButton *btnDateTypeToogle;

//@property (retain, nonatomic) DateNavigationController *DateNav;
@property (retain, nonatomic) NSArray *m_hijriDate;
@property (retain, nonatomic) UIButton *btnNext;
@property (retain, nonatomic) UIButton *btnPrev;

@property (retain, nonatomic) NSArray *daysOfTheWeek;
@property (retain, nonatomic) NSArray *monthsOfTheYear;

@property (retain, nonatomic) NSDate *curDate;
@property (retain, nonatomic) MyDate *curMyDate;

@property (assign, nonatomic) id<navigateDateDelegate> delegate;

@property (assign, nonatomic) NSArray *hMonthsOfTheYear;
@property (assign, nonatomic) NSArray *hMonthsOfTheYearArabic;

//-(void)changeDate:(id)sender;

-(NSString *)getDateLabel;
-(NSString *)getDayLabel;
-(void)changeDate:(id)sender;
-(void)moveNext;
-(void)movePrevious;

-(void)gotoDate:(NSDate *)newDate;
-(void)updateDateLabels;

-(IBAction)tapToScroll:(id)sender;

+(DateNavigationController *)insertDateNav:(id)target:(NSDate *)curDate;
-(NSString *)getDateLabelHijri;

@end


@protocol navigateDateDelegate
@optional
-(void)moveToNextDay:(DateNavigationController *)dvc withNewDate:(NSDate *)newDate;
-(void)moveToPrevDay:(DateNavigationController *)dvc withNewDate:(NSDate *)newDate;
-(void)tap:(int)dir;
@end
