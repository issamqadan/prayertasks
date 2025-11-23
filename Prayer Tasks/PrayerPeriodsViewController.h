//
//  PrayerPeriodsViewController.h
//  Prayer Tasks
//
//  Created by Issam Qadan on 10/17/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "PrayerPeriodsView.h"
#import "PrayerFactory.h"
#import "MyTime.h"
#import "PrayerPeriodBlock.h"

@protocol prayPeriodReadyDelegate; 


@interface PrayerPeriodsViewController : UIViewController<prayerCalculatedDelegate>
{
    UISwipeGestureRecognizer *PrayerUpRecognizer;
    UISwipeGestureRecognizer *PrayerDownRecognizer;
    
    PrayerFactory *pf;
    NSMutableArray *prayerTimesHourByHour;
    
    NSMutableArray *prayerTimes;
    NSMutableArray *prayerPeriods;
    
    NSMutableArray *selectedPrayerTimes;
    
    UIButton *FajrPeriod;
    UIButton *DohaPeriod;
    UIButton *ThuhrPeriod;
    UIButton *AsrPeriod;
    UIButton *MaghribPeriod;
    UIButton *IshaPeriod;
    UIButton *nightTimePeriod;
    
    float fScale;
    float fWidth;
    float fxLocation;
    float fyLocation;
    
    id<prayPeriodReadyDelegate> delegate;
    
    UIActivityIndicatorView *waitingToBeReady;
    
    CGRect whereToInsertTheIndicator;
    // sh. Mohammed Abdurrahman 971-570-1589
    
    PrayerPeriodsView *pview;
    
    NSDate *prayerDate;
    
    SavedSettings *activeSavedSettings;
}

@property (retain, nonatomic) SavedSettings *activeSavedSettings;

@property (retain, nonatomic) UISwipeGestureRecognizer *PrayerUpRecognizer;
@property (retain, nonatomic) UISwipeGestureRecognizer *PrayerDownRecognizer;

@property (assign) CGRect whereToInsertTheIndicator;

@property (retain, nonatomic) IBOutlet PrayerPeriodsView *pview;

@property (retain, nonatomic) NSDate *prayerDate;

@property (retain, nonatomic) NSMutableArray *selectedPrayerTimes;

@property (retain, nonatomic) PrayerFactory *pf;
@property (retain, nonatomic) NSMutableArray *prayerTimesHourByHour;
@property (retain, nonatomic) NSMutableArray *prayerTimes;

@property (retain, nonatomic) NSMutableArray *prayerPeriods;

@property (retain, nonatomic) UIButton *FajrPeriod;
@property (retain, nonatomic) UIButton *ThuhrPeriod;
@property (retain, nonatomic) UIButton *AsrPeriod;
@property (retain, nonatomic) UIButton *MaghribPeriod;
@property (retain, nonatomic) UIButton *IshaPeriod;
@property (retain, nonatomic) UIButton *nightTimePeriod;

@property (retain, nonatomic) UIActivityIndicatorView *waitingToBeReady;

@property (assign) float fScale;

@property (assign) float fWidth;
@property (assign) float fxLocation;
@property (assign) float fyLocation;

@property (assign, nonatomic) id<prayPeriodReadyDelegate> delegate;

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil withPrayerDate:(NSDate *)prayerDate;

-(NSMutableArray *)_getColors:(float)fAlpha;
+(NSArray *)getColorsLight:(float)fAlpha;
-(void) _createPrayerPeriods;
-(void) insertPrayerPeriods;
+(float)getYLocation:(MyTime *)curPrayerTime :(float) scale;
+(NSMutableArray *)getColors:(float)fAlpha;
+(NSArray *)getColorsDark:(float)fAlpha;
-(void)toggleColor;
-(void)updateCalcWithDate:(NSDate *)inDate;
-(UIButton *)getOnePeriod:(MyTime *)curTime :(MyTime *)nextTime :(NSString *)caption;


-(void)go;

@end

@protocol prayPeriodReadyDelegate
-(void)prayerPeriodsAreReady:(PrayerPeriodsViewController *)prayerPeriod;
-(void)prayerPeriodsIsUpdated:(PrayerPeriodsViewController *)prayerPeriod;
-(void)tapToHide;
-(void)gotoNextPrayer;
-(void)gotoPreviousPrayer;
@end
