//
//  SavedSettings.h
//  Guided Cal
//
//  Created by Issam Qadan on 11/27/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Location.h"

@interface SavedSettings : NSObject
{
    int _showTodayOrGoto;
    BOOL _notAutopickCalcMethod;
    float _longituade;
    float _latitude;
    float _altitude;
    
    float _customFajrAngle;
    float _customIshaAngle;
    
    NSString *_cityName;
    NSString *_country;
    
    int _mathhab;
    int _calculationMethod;
    BOOL _dls;
    
    BOOL _autoCalculate;
    int _prayerNamesDisplayOptions;
    
    NSDate *_lastDate;
    BOOL bHijriSupport;
    
    NSMutableArray *_pickedCalendars;
}

@property (assign) int dlsState; // 0 auto 1 on 2 off

@property (assign) BOOL bAlreadyShowWarningAboutGrantingAccessToCalendar;

@property (assign) int m_dateDisplayOptions;
@property (assign) int _showTodayOrGoto;

@property (assign) BOOL bDontWarnMeAboutUpdatingNoneLocalCalendar;
@property (assign) BOOL bHijriSupport;

@property (assign) int _prayerNamesDisplayOptions;

@property (assign) BOOL _notAutopickCalcMethod;

@property (retain, nonatomic) NSMutableArray *_pickedCalendars;
@property (assign) float _altitude;

@property (assign) float _longituade;
@property (assign) float _latitude;

@property (retain, nonatomic) NSString *_cityName;
@property (retain, nonatomic) NSString *_country;

@property (assign) int _mathhab;
@property (assign) int _calculationMethod;
@property (assign) BOOL _dls;

@property (assign) float _customFajrAngle;
@property (assign) float _customIshaAngle;

@property (assign) BOOL _autoCalculate;

@property (retain, nonatomic) NSDate *_lastDate;


-(void)saveCalendars:(NSArray *)cals;
-(NSArray *)getCalendars;

-(Location *)getSavedLocation;

- (void)loadSettings;
- (void)saveSettings;

-(NSString *)toString;

@end
