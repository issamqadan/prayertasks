//
//  SavedSettings.m
//  Guided Cal
//
//  Created by Issam Qadan on 11/27/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import "SavedSettings.h"

@implementation SavedSettings
@synthesize _showTodayOrGoto, _prayerNamesDisplayOptions, _notAutopickCalcMethod, _pickedCalendars, _altitude, _longituade, _latitude, _cityName, _country, _mathhab, _calculationMethod, _dls, _autoCalculate, _lastDate;//, _customFajrAngle, _customIshaAngle;
@synthesize _customFajrAngle, _customIshaAngle, bDontWarnMeAboutUpdatingNoneLocalCalendar;
@synthesize m_dateDisplayOptions, bAlreadyShowWarningAboutGrantingAccessToCalendar, bHijriSupport, dlsState;


- (id)init
{
    self = [super init];
    if (self) 
    {
        //[self loadSettings];
    }
    
    return self;
}

-(void)saveCalendars:(NSArray *)cals
{
    self._pickedCalendars = [NSMutableArray arrayWithArray:cals];
    
    NSString *_str = [self._pickedCalendars componentsJoinedByString:@","];
    
    NSUserDefaults *prefs = [NSUserDefaults standardUserDefaults];
    [prefs removeObjectForKey:@"Calendars"];
    
    [prefs synchronize];
    
    [prefs setObject:_str forKey:@"Calendars"];
	
	[prefs synchronize];	
}

-(NSArray *)getCalendars
{
    NSUserDefaults *prefs = [NSUserDefaults standardUserDefaults];
    
    NSString *_calStr = @"";
    if ([prefs objectForKey:@"Calendars"]!=nil)
    {
        _calStr = [prefs objectForKey:@"Calendars"];
    }
    else
    {
        return nil;
    }
    
    NSLog(@"Cals=%@", _calStr);
    
    NSArray *cals = [[NSArray alloc] init];
    
    if ([_calStr length]!=0)
    {
        cals = [_calStr componentsSeparatedByString:@","];
        self._pickedCalendars = [NSMutableArray arrayWithArray:cals];
    }
    
    return  cals;
}

- (void)saveSettings
{
	NSUserDefaults *prefs = [NSUserDefaults standardUserDefaults];
    
    [prefs setBool:self._notAutopickCalcMethod forKey:@"notAutopickCalcMethod"];
    [prefs setBool:self.bDontWarnMeAboutUpdatingNoneLocalCalendar forKey:@"bDontWarnMeAboutUpdatingNoneLocalCalendar"];
    
    [prefs setInteger:self._showTodayOrGoto forKey:@"ShowTodayOrGoto"];
    [prefs setInteger:self.dlsState forKey:@"dlsState"];
    
    [prefs setObject:_lastDate forKey:@"LastDate"];
    [prefs setObject:_cityName forKey:@"CityName"];
    [prefs setObject:_country forKey:@"Country"];
    [prefs setFloat:_longituade forKey:@"Longitude"];
    [prefs setFloat:_latitude forKey:@"Latitude"];
    [prefs setFloat:_altitude forKey:@"Altitude"];
    [prefs setInteger:_mathhab forKey:@"Mathhab"];
    [prefs setInteger:self._prayerNamesDisplayOptions forKey:@"prayerNamesDisplayOptions"];
    [prefs setInteger:_calculationMethod forKey:@"CalculationMeothod"];
    [prefs setBool:_autoCalculate forKey:@"AutoCalc"];
    [prefs setBool:_dls forKey:@"DLS"];
    [prefs setBool:self.bHijriSupport forKey:@"HijriSupport"];
    [prefs setBool:self.bAlreadyShowWarningAboutGrantingAccessToCalendar forKey:@"AlreadyShowWarningAboutGrantingAccessToCalendar"];
    [prefs setFloat:self._customFajrAngle forKey:@"CustomFajrAngle"];
    [prefs setFloat:self._customIshaAngle forKey:@"CustomIshaAngle"];
    [prefs setInteger:m_dateDisplayOptions forKey:@"dateDisplayOptions"];
    
    //NSString *_str = [self._pickedCalendars componentsJoinedByString:@","];
    //[prefs setObject:_str forKey:@"Calendars"];
	
	[prefs synchronize];	
}

- (void)loadSettings
{
	/*
     Restart any tasks that were paused (or not yet started) while the application was inactive. If the application was previously in the background, optionally refresh the user interface.
     */
	NSUserDefaults *prefs = [NSUserDefaults standardUserDefaults];
	
	if ([prefs objectForKey:@"LastDate"]!=nil)
	{
        self._lastDate = [prefs objectForKey:@"LastDate"];
    }
	if ([prefs objectForKey:@"CityName"]!=nil)
	{
        self._cityName = [prefs objectForKey:@"CityName"];
    }
    if ([prefs objectForKey:@"Country"]!=nil)
	{
        self._country = [prefs objectForKey:@"Country"];
    }
    
    NSString *_calStr = @"";
    if ([prefs objectForKey:@"Calendars"]!=nil)
    {
        _calStr = [prefs objectForKey:@"Calendars"];
    }
    
    self._pickedCalendars = [NSMutableArray arrayWithArray:[_calStr componentsSeparatedByString:@","]];
    
    self.bDontWarnMeAboutUpdatingNoneLocalCalendar = [prefs boolForKey:@"bDontWarnMeAboutUpdatingNoneLocalCalendar"];
    
    self._customFajrAngle = [prefs floatForKey:@"CustomFajrAngle"];
    self._customIshaAngle = [prefs floatForKey:@"CustomIshaAngle"];
	self._longituade = [prefs floatForKey:@"Longitude"];
    self._latitude = [prefs floatForKey:@"Latitude"];
    self._altitude = [prefs floatForKey:@"Altitude"];
    self.bHijriSupport = [prefs boolForKey:@"HijriSupport"];
    self.dlsState = [prefs integerForKey:@"dlsState"];
    
    self._notAutopickCalcMethod = [prefs boolForKey:@"notAutopickCalcMethod"];
    
    self._mathhab = [prefs integerForKey:@"Mathhab"];
    self._prayerNamesDisplayOptions = [prefs integerForKey:@"prayerNamesDisplayOptions"];
    self.m_dateDisplayOptions = [prefs integerForKey:@"dateDisplayOptions"];
    self._calculationMethod = [prefs integerForKey:@"CalculationMeothod"];
    
    self._autoCalculate = [prefs boolForKey:@"AutoCalc"];
    self.bAlreadyShowWarningAboutGrantingAccessToCalendar = [prefs boolForKey: @"AlreadyShowWarningAboutGrantingAccessToCalendar"];
    self._dls = [prefs boolForKey:@"dls"];
    
    self._showTodayOrGoto =  [prefs integerForKey:@"ShowTodayOrGoto"];
    NSLog(@"%@", [self toString]);
}

-(NSString *)toString
{
    NSString *str = [NSString stringWithFormat:@"%f %f %@ %@", self._longituade, self._latitude, self._cityName, self._country];
    return str;
}

-(Location *)getSavedLocation
{
    
}


@end
