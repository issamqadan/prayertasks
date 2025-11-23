//
//  Shared.h
//  Guided Cal
//
//  Created by Issam Qadan on 1/25/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Prayer_TasksAppDelegate.h"
#import "SavedSettings.h"
#import "PrayerFactory.h"


@class RootViewController;


#define D_MINUTE                60
#define TV_INI_GESTURES_COUNT   4
#define MATHHAB                 0 

@interface Shared : NSObject
{
    
}

+(void)setIsIOS6:(BOOL)state;

+(BOOL)isIOS6;

+(void)setGrantedAccessToCalendarState:(BOOL)granted;
+(BOOL)grantedAccessToCalendar;

+(BOOL)isSplashMode;

+(void)setGrantedState:(BOOL)granted;

+(NSString *)getHijriMonthsArabic;
+(NSString *)getHijriMonthsEnglish;


+(UIColor *)getViewSwitcherColor;
+(UIColor *)getLabelColor;
+(UIColor *)getBGColor;
+(UIColor *)getPickedCellColor;
+(UIColor *)getBottobBarColor;

+(UIColor *)getBGDarkColor;

+(UIColor *)getBGLightColor;

+(UIColor *)getTXTColor;
+(float)getScreenHeight;

+(UIColor *)getBorderColor;

+(UIColor *)getNiceBlue;
+(UIColor *)getNiceBlueLight;
+(UIColor *)getNiceBlueDark;
+(UIColor *)getNiceBlueDarkest;

+(UIColor *)getTopBarColor;
+(NSString *)getPrayerLabels;
+(PrayerFactory *)getActivePrayerFactory;
+(void)setActivePrayerFactory:(PrayerFactory *)pf;
+(NSArray *)getLocationInfoArray;
+(NSDate *)getNSDate:(int)year:(int)month:(int)day;
//+(NSString *)getPrayerTitles:(int)prayerIndex;
+(NSString *)getPrayerTitles:(int)prayerIndex:(BOOL)forPeriods;

+(int)getCalMethodForCurrentLocation:(BOOL)refreshLocation;

+(void)setRootViewController:(RootViewController *)inRoot;
+(RootViewController *)getRootViewController;
+(NSString *)getPrayerTitlesFullCaption:(int)prayerIndex:(BOOL)forPeriods;

//+(NSString *)getPrayerEventString:(PrayerEvent *)pe;

+(void)setActiveDate:(NSDate *)value;
+(NSDate *)getActiveDate;

+(NSString *)getDateLabelHijri:(NSDate *)inDate;

+(void) addGradientToolBar:(UIButton *) _button;
+(NSString *)getPrayerEventString:(id)pe;
+(NSArray *)DaysOfTheWeek;
+(NSString *)getDayOfTheWeekFromNSDate:(NSDate *)inDate;
+(id)getImageViewForPrayerEvent:(NSString *)eventId;
+(NSString *)getPrayerEventString:(int)prayerIndex:(int)beforeOrAfter:(NSDate *)eventDate:(int)duration:(int)buffer;
+(NSString *)trimEventIDFromRepeatText:(NSString *)event;
+(EKCalendar *)getDefaultCalendar;
+(NSArray *)getCaledandar;
+(SavedSettings *)getSettings;
+(Prayer_TasksAppDelegate *)appDelegate;
+(NSString *)getDateStringMedium:(NSDate *)inDate;
+(NSMutableArray *)PrayerTimesLabelEnglish;
+(NSMutableArray *)PrayerTimesLabelArabicEnglish;
+(NSMutableArray *)PrayerTimesLabelArabic;
+(NSArray *)DaysOfTheWeek;
+(void)setCommonColor:(UIColor *)color;
+(UIColor *)getCommonColor;
+(id)searchInArrayWithPred:(NSMutableArray *)anArray:(NSString *)predicateFormat;
+(void) addGradient:(UIButton *) _button;
+(void)setEventStore:(EKEventStore *)store;
+(EKEventStore *)getEventStore;
+(NSMutableArray *) getSelectedCalendars;
+(UITableView *)getEventsForDay:(NSDate *)inDate;
+(NSString *)toString:(int)value;
+(NSArray *)convertGeorgianToHijr:(NSDate *)inDate;

@end
