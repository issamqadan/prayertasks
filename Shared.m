 //
//  Shared.m
//  Guided Cal
//
//  Created by Issam Qadan on 1/25/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import "Shared.h"
#import "RootViewController.h"
#import "CalendarListViewController.h"
#import "CalendarPeriodsViewController.h"

@implementation Shared
//@"الفجر", @"الشروق", @"الظهر", @"العصر", @"المغرب", @"العشاء"
#define PRAYERS_LABELS @" ,Dawn,Sunrise,Noon,Afternoon,Sunset,Night"
#define HIJRI_MONTHS_ARABIC @"محرم:صفر:ربيع اول:ربيع ثاني:جمادي اول:جمادي ثاني:رجب:شعبان:رمضان:شوال:ذي القعدة:ذي الحجة"
#define HIJRI_MONTHS_ENGLISH_E @"Muharram:Safar:RabiAwal:RabiThani:JamadAwal:JamadThani:Rajab:Shaban:Ramadan:Shawal:ThulQada:ThulHija"
#define HIJRI_MONTHS_ENGLISH @"Muharram:Safar:Rabi' al-awwal:Rabi' al-thani:Jumada al-awwal:Jumada al-thani:Rajab:Sha'aban:Ramadan:Shawwal:Dhu al-Qi'dah:Dhu al-Hijjah"

static UIColor *commonColor;
static SavedSettings *sharedSettings;
static EKEventStore *activeStore;
static PrayerFactory *activePF;
static RootViewController *activeRootViewController;
static NSDate *activeDate;
static BOOL bCalendarAccessIsGranted;
static BOOL bIsIOS6;

static BOOL IS_SPLASH_MODE = NO;

#define NICE_BLUE_LIGHT [[UIColor alloc] initWithRed:0.6 green:0.6 blue:0.65 alpha:1]
#define NICE_BLUE [[UIColor alloc] initWithRed:0.4 green:0.4 blue:0.45 alpha:1]
#define NICE_BLUE_DARK [[UIColor alloc] initWithRed:0.25 green:0.25 blue:0.30 alpha:1]
#define NICE_BLUE_DARKEST [[UIColor alloc] initWithRed:0.05 green:0.05 blue:0.1 alpha:1]
#define DATEBAR_COLOR [[UIColor alloc] initWithRed:0.60f green:0.3f blue:0.00f alpha:1.0f]

#define VIEW_SWITCHER_COLOR [[UIColor alloc] initWithRed:0.4f green:0.2f blue:0.0f alpha:1.0f]
#define BOTTOM_BAR_COLOR [[UIColor alloc] initWithRed:0.15f green:0.075f blue:0.0f alpha:1.0f]

#define LABEL_COLOR [[UIColor alloc] initWithRed:0.95 green:0.75 blue:0.55 alpha:0.35]
#define BG_COLOR [[UIColor alloc] initWithRed:0.25 green:0.20 blue:0.15 alpha:1.0f]
#define BG_DARK_COLOR [[UIColor alloc] initWithRed:0.15 green:0.1 blue:0.05 alpha:1.0f]
#define BG_PICKED_COLOR [[UIColor alloc] initWithRed:0.20 green:0.20 blue:0.25f alpha:1.0f]

#define BG_LIGHT_COLOR [[UIColor alloc] initWithRed:0.5 green:0.45 blue:0.40 alpha:1.0f]
#define TXT_COLOR [[UIColor alloc] initWithRed:0.9f green:0.8f blue:0.7f alpha:1.0f]
#define BORDER_COLOR [[UIColor alloc] initWithRed:0.3 green:0.25 blue:0.2 alpha:1.0f]

//RGB color macro
#define UIColorFromRGB(rgbValue) [UIColor \
colorWithRed:((float)((rgbValue & 0xFF0000) >> 16))/255.0 \
green:((float)((rgbValue & 0xFF00) >> 8))/255.0 \
blue:((float)(rgbValue & 0xFF))/255.0 alpha:1.0]

//RGB color macro with alpha
#define UIColorFromRGBWithAlpha(rgbValue,a) [UIColor \
colorWithRed:((float)((rgbValue & 0xFF0000) >> 16))/255.0 \
green:((float)((rgbValue & 0xFF00) >> 8))/255.0 \
blue:((float)(rgbValue & 0xFF))/255.0 alpha:a]

+(void)setIsIOS6:(BOOL)state
{
    bIsIOS6=state;
}

+(BOOL)isIOS6
{
    return bIsIOS6;
}

+(void)setGrantedAccessToCalendarState:(BOOL)granted
{
    bCalendarAccessIsGranted = granted;
}

+(BOOL)grantedAccessToCalendar
{
    return bCalendarAccessIsGranted;
}

+(NSString *)getHijriMonthsArabic
{
    return HIJRI_MONTHS_ARABIC;
}

+(NSString *)getHijriMonthsEnglish
{
    return HIJRI_MONTHS_ENGLISH;
}

+(BOOL)isSplashMode
{
    return IS_SPLASH_MODE;
}

+(UIColor *)getBottobBarColor
{
    return BOTTOM_BAR_COLOR;
}

+(UIColor *)getViewSwitcherColor
{
    return VIEW_SWITCHER_COLOR;
}
+(UIColor *)getPickedCellColor
{
    return BG_PICKED_COLOR;
}

+(UIColor *)getLabelColor
{
    return LABEL_COLOR;
}

+(UIColor *)getBGColor
{
    return BG_COLOR;
    //return BG_DARK_COLOR;   
}

+(UIColor *)getBGDarkColor
{
    //return BG_COLOR;
    return BG_DARK_COLOR;
    
}

+(UIColor *)getBGLightColor
{
    return BG_LIGHT_COLOR;
    
}

+(UIColor *)getTXTColor
{
    return TXT_COLOR;
    
}

+(UIColor *)getBorderColor
{
    return BORDER_COLOR;
    
}

+(UIColor *)getNiceBlue
{
    return NICE_BLUE;
}

+(UIColor *)getNiceBlueLight
{
    return NICE_BLUE_LIGHT;
}

+(UIColor *)getNiceBlueDark
{
    return NICE_BLUE_DARK;
}

+(UIColor *)getNiceBlueDarkest
{
    return NICE_BLUE_DARKEST;
}

+(UIColor *)getTopBarColor
{
    return DATEBAR_COLOR;
}

+(NSString *)getPrayerLabels
{
    return PRAYERS_LABELS;
}

+(void)setActiveDate:(NSDate *)value
{
    activeDate = value;
}
+(NSDate *)getActiveDate
{
    return activeDate;
}

+(void)setRootViewController:(RootViewController *)inRoot
{
    activeRootViewController = inRoot;
}

+(RootViewController *)getRootViewController
{
    return activeRootViewController;
}

+(PrayerFactory *)getActivePrayerFactory
{
    return activePF;
}

+(void)setActivePrayerFactory:(PrayerFactory *)pf
{
    activePF=pf;
}

+(NSString *)getDateLabelHijri:(NSDate *)inDate
{
    //int dayOfWeekIndex = self.curDate.weekday-1;
    //NSLog(@"Day of the week index = %i", dayOfWeekIndex);
    NSArray *m_hijriDate = [Shared convertGeorgianToHijr:inDate];
    NSArray *hMonthsOfTheYearArabic = [[NSArray alloc] initWithArray:[[Shared getHijriMonthsArabic] componentsSeparatedByString:@":"]];
    NSArray *hMonthsOfTheYear = [[NSArray alloc] initWithArray:[[Shared getHijriMonthsEnglish] componentsSeparatedByString:@":"]];
    
    if ([Shared getSettings]._prayerNamesDisplayOptions!=0 && [Shared getSettings]._prayerNamesDisplayOptions!=1)
    {
        return  [NSString stringWithFormat:@"%i %@ %i",
                 [[m_hijriDate objectAtIndex:0] intValue], [hMonthsOfTheYearArabic objectAtIndex:[[m_hijriDate objectAtIndex:1] intValue]-1], [[m_hijriDate objectAtIndex:2] intValue]];
    }
    else
    {
        return  [NSString stringWithFormat:@"%@ %i %i", [hMonthsOfTheYear objectAtIndex:[[m_hijriDate objectAtIndex:1] intValue]-1],
             [[m_hijriDate objectAtIndex:0] intValue], [[m_hijriDate objectAtIndex:2] intValue]];
    }
}

+(id)getImageViewForPrayerEvent:(NSString *)eventId
{
    PrayerEvent *pe = [[PrayerEvent alloc] initWithString:eventId];
    if (pe!=nil)
    {
        UIImage *img = [UIImage imageNamed:[NSString stringWithFormat:@"icon_0%i.png", pe.prayerIndex]];
        UIImageView *imgV = [[[UIImageView alloc] initWithImage:img] autorelease];
        
        return imgV;
    }
    return nil;
}

+(NSDate *)getNSDate:(int)year:(int)month:(int)day
{
    unsigned unitFlags = NSYearCalendarUnit | NSMonthCalendarUnit |  NSDayCalendarUnit | NSHourCalendarUnit | NSMinuteCalendarUnit | NSSecondCalendarUnit;
    //NSDate *date = [NSDate date];
    NSCalendar *calendar = [NSCalendar currentCalendar];
    NSDateComponents *comps = [calendar components:unitFlags fromDate:[NSDate date]];
    
    [comps setDay:day];
    [comps setMonth:month];
    [comps setYear:year];
    
    NSDate *eDate = [calendar dateFromComponents:comps];
    return eDate;
}

+(NSArray *)getLocationInfoArray
{
    NSArray *arr = [activePF.prayer.location getLocationInfo];
    return arr;
}

+(void)setEventStore:(EKEventStore *)store
{
    activeStore = store;
}
+(EKEventStore *)getEventStore
{
    if (activeStore==nil)
    {
        __block BOOL bAccessGranted=NO;
        
        void (^loadCals)();
        
        loadCals = ^
        {
            //NSLog(@"Hi!");
            bCalendarAccessIsGranted=bAccessGranted;
        };
        
        //@selector(apiOperation: didCompleteWithResult:)
        //BOOL respondToIt = [activeStore respondsToSelector:@selector(requestAccessToEntityType:)];
        activeStore= [[EKEventStore alloc] init];
        
       // [activeStore res]
        if ([EKEventStore instancesRespondToSelector:@selector(requestAccessToEntityType: completion:)])
        {
            [Shared setIsIOS6:YES];
            
            [activeStore requestAccessToEntityType:EKEntityTypeEvent completion:^(BOOL granted, NSError *error)
             {
                 // handle access here
                 bAccessGranted=granted;
                 loadCals();
             }];
        }
        else
        {
            [Shared setIsIOS6:NO];
            bCalendarAccessIsGranted = YES;// in case it's for pre- iOS6
            //bAlreadyShowWarningAboutGrantingAccessToCalendar
        }
        
        /*if (!bCalendarAccessIsGranted)
        {
            //activeStore= nil;//[[EKEventStore alloc] init];
            [activeStore release];
            return nil;
        }*/
        
    }
    return activeStore;
}

+(void)setGrantedState:(BOOL)granted
{
    if (granted)
    {
        //activeStore= [[EKEventStore alloc] init];
        NSLog(@"We have calendars");
    }
    else
    {
        NSLog(@"We DON'T have calendars");
    }
    
}

+(float)getScreenHeight
{
    return [[UIScreen mainScreen] bounds].size.height;
}

+(SavedSettings *)getSettings
{
    if (sharedSettings==nil)
    {
        SavedSettings *_settings = [[SavedSettings alloc] init];
        sharedSettings = _settings;
    }
    
    [sharedSettings loadSettings];
    
    if (sharedSettings._cityName==nil)
    {
        sharedSettings = nil;
    }
    
    return sharedSettings;
}

+(int)getCalMethodForCurrentLocation:(BOOL)refreshLocation
{
    NSString *_curCountry=@"";
    if (refreshLocation)
    {
        PrayerFactory *_pf = [[PrayerFactory alloc] init];
        [_pf refreshLocation];
        _curCountry = _pf.sCountry;
        [_pf release];
    }
    else
    {
        _curCountry = [Shared getActivePrayerFactory].sCountry;
    }
    
    int iCalcMethod = [CalculationMethod getCalMethodIndexWithCountryCode:_curCountry];
    return iCalcMethod;
}

+(void) addGradientToolBar:(UIButton *) _button 
{
    if ([[_button.layer sublayers] count]>1)
    {
        return;
    }
    
    // Add Border
    CALayer *layer = _button.layer;
    layer.cornerRadius = 8.0f;
    layer.masksToBounds = YES;
    layer.borderWidth = 1.0f;
    layer.borderColor = [UIColor colorWithWhite:0.5f alpha:0.2f].CGColor;
    
    
    
    // Add Shine
    CAGradientLayer *shineLayer = [CAGradientLayer layer];
    shineLayer.frame = layer.bounds;
    shineLayer.colors = [NSArray arrayWithObjects:
                         (id)[UIColor colorWithWhite:1.0f alpha:0.4f].CGColor,
                         (id)[UIColor colorWithWhite:1.0f alpha:0.1f].CGColor,
                         (id)[UIColor colorWithWhite:0.75f alpha:0.1f].CGColor,
                         (id)[UIColor colorWithWhite:0.4f alpha:0.1f].CGColor,
                         (id)[UIColor colorWithWhite:1.0f alpha:0.4f].CGColor,
                         nil];
    
    shineLayer.locations = [NSArray arrayWithObjects:
                            [NSNumber numberWithFloat:0.0f],
                            [NSNumber numberWithFloat:0.5f],
                            [NSNumber numberWithFloat:0.5f],
                            [NSNumber numberWithFloat:0.90f],
                            [NSNumber numberWithFloat:1.0f],
                            nil];
    
    [layer addSublayer:shineLayer];
}

+(void) addGradient:(UIButton *) _button 
{
    
    // Add Border
    CALayer *layer = _button.layer;
    layer.cornerRadius = 8.0f;
    layer.masksToBounds = YES;
    layer.borderWidth = 1.0f;
    layer.borderColor = [UIColor colorWithWhite:0.5f alpha:0.2f].CGColor;
    
    // Add Shine
    CAGradientLayer *shineLayer = [CAGradientLayer layer];
    shineLayer.frame = layer.bounds;
    shineLayer.colors = [NSArray arrayWithObjects:
                         (id)[UIColor colorWithWhite:1.0f alpha:0.4f].CGColor,
                         (id)[UIColor colorWithWhite:1.0f alpha:0.2f].CGColor,
                         (id)[UIColor colorWithWhite:0.75f alpha:0.2f].CGColor,
                         (id)[UIColor colorWithWhite:0.4f alpha:0.2f].CGColor,
                         (id)[UIColor colorWithWhite:1.0f alpha:0.4f].CGColor,
                         nil];
    shineLayer.locations = [NSArray arrayWithObjects:
                            [NSNumber numberWithFloat:0.0f],
                            [NSNumber numberWithFloat:0.5f],
                            [NSNumber numberWithFloat:0.5f],
                            [NSNumber numberWithFloat:0.8f],
                            [NSNumber numberWithFloat:1.0f],
                            nil];
    [layer addSublayer:shineLayer];
}

+(NSString *)getPrayerEventString:(id)pe
{
    PrayerEvent *_pe = pe;
    EKEvent *_event = [[Shared getEventStore] eventWithIdentifier:_pe.eventId];
    
    NSString *prayerEventStr = [Shared getPrayerEventString:_pe.prayerIndex :_pe.beforeOrAfter :_event.startDate :_pe.duration :_pe.gapAmount];
    
    return prayerEventStr;
}

+(NSString *)getDayOfTheWeekFromNSDate:(NSDate *)inDate
{
    int weekday = [inDate weekday]-1;
    
    NSString *str = [NSString stringWithFormat:@"%@", [[Shared DaysOfTheWeek] objectAtIndex:weekday]];
    
    return str;
}

+(NSString *)getPrayerEventString:(int)prayerIndex:(int)beforeOrAfter:(NSDate *)eventDate:(int)duration:(int)buffer
{
    NSString *beforeOrAfterString = beforeOrAfter==0?@"before":@"after";
    NSString *prayerStr =[Shared getPrayerTitlesFullCaption:prayerIndex
                                                           :NO];//[NSString stringWithFormat:@"%@ %@",[[Shared PrayerTimesLabelEnglish] objectAtIndex:prayerIndex], [[Shared PrayerTimesLabelArabic] objectAtIndex:prayerIndex]];
    
    //NSString *str = [NSString stringWithFormat:@" Date: %@\n", [Shared getDateStringMedium:eventDate]];
    NSString *str = [NSString stringWithFormat:@"%i minutes %@\n%@", buffer, beforeOrAfterString, prayerStr];
    str = [NSString stringWithFormat:@"%@\nEvent Duration: %i minutes", str, duration];
    
    return str;
}

/*
+(NSString *)getPrayerEventString:(int)prayerIndex:(int)beforeOrAfter:(NSDate *)eventDate:(int)duration:(int)buffer
{
    NSString *beforeOrAfterString = beforeOrAfter==0?@"Before":@"After";
    NSString *prayerStr =[NSString stringWithFormat:@" %@ %@ %@",beforeOrAfterString, [[Shared PrayerTimesLabelArabicEnglish] objectAtIndex:prayerIndex], [[Shared PrayerTimesLabelArabic] objectAtIndex:prayerIndex]];
    
    NSString *str = [NSString stringWithFormat:@" Date: %@\n", [Shared getDateStringMedium:eventDate]];
    str = [NSString stringWithFormat:@"%@ At: %i minutes \n%@\n", str, buffer, prayerStr];
    str = [NSString stringWithFormat:@"%@ Duration:%i minutes", str, duration];
    
    return str;
}
*/

+(NSString *)trimEventIDFromRepeatText:(NSString *)eventID
{
    NSRange range = [eventID rangeOfString:@"<!ExceptionDate!>"];
    NSRange anotherRange = [eventID rangeOfString:@"/"];
    
    int location=0;
    
    if (range.length>0)
    {
        location = range.location;
    }
    else if (anotherRange.length>0)
    {
        location = anotherRange.location;
    }
    else 
    {
        location=0;
    }
    NSRange iniRage = NSMakeRange(0, location);
    NSString *trimmedEventID = @"";
    if (location>0)
    {
        trimmedEventID = [eventID substringWithRange:iniRage];
        NSLog(@"cool event id =  %@", trimmedEventID);
    }
    else 
    {
        trimmedEventID = eventID;
    }
    
    return trimmedEventID;
}

+(Prayer_TasksAppDelegate *)appDelegate
{
	return (Prayer_TasksAppDelegate *)[[UIApplication sharedApplication] delegate];
}

+(NSString *)getDateStringMedium:(NSDate *)inDate
{
    NSDateFormatter *dateFormatter = [[[NSDateFormatter alloc] init] autorelease];
    [dateFormatter setDateStyle:NSDateFormatterLongStyle];
    
    return [dateFormatter stringFromDate:inDate];
}

+(NSMutableArray *)PrayerTimesLabelArabicEnglishPeriod
{
    return ([[[NSMutableArray alloc] initWithObjects:@"Fajr", @"Dhoha", @"Thuhur", @"Asr", @"Maghrib", @"Isha", nil] autorelease]);
}

+(NSMutableArray *)PrayerTimesLabelEnglishPeriod
{
    return ( [[[NSMutableArray alloc] initWithObjects:@"Dawn", @"Morning", @"Noon", @"Afternoon", @"Sunset", @"Night", nil] autorelease]);
}
+(NSMutableArray *)PrayerTimesLabelArabicPeriod
{
    return ([[[NSMutableArray alloc] initWithObjects:@"الفجر", @"الضحى", @"الظهر", @"العصر", @"المغرب", @"العشاء", nil] autorelease]);
}

+(NSMutableArray *)PrayerTimesLabelArabicEnglish
{
    return ([[[NSMutableArray alloc] initWithObjects:@"Fajr", @"Shuruq", @"Thuhur", @"Asr", @"Maghrib", @"Isha", nil] autorelease]);
}

+(NSMutableArray *)PrayerTimesLabelEnglish
{
    return ( [[[NSMutableArray alloc] initWithObjects:@"Dawn", @"Sunrise", @"Noon", @"Afternoon", @"Sunset", @"Night", nil] autorelease]);
}
+(NSMutableArray *)PrayerTimesLabelArabic
{
    return ([[[NSMutableArray alloc] initWithObjects:@"الفجر", @"الشروق", @"الظهر", @"العصر", @"المغرب", @"العشاء", nil] autorelease]);
}

+(NSString *)getPrayerTitlesFullCaption:(int)prayerIndex:(BOOL)forPeriods
{
    NSArray *prayerTitle = [[Shared getPrayerTitles:prayerIndex
                                                   :NO] componentsSeparatedByString:@":"];
    NSString *prayerCap = [prayerTitle objectAtIndex:0];
    if ([prayerTitle count]==2) 
    {
        prayerCap = [NSString stringWithFormat:@"%@ %@", prayerCap, [prayerTitle objectAtIndex:1]];
    }
    
    return prayerCap;
}

+(NSString *)getPrayerTitles:(int)prayerIndex:(BOOL)forPeriods
{
    NSString *str=@"";
    SavedSettings *settings = [Shared getSettings];
    
    NSMutableArray *arrA = forPeriods?[Shared PrayerTimesLabelArabicPeriod]:[Shared PrayerTimesLabelArabic];
    NSMutableArray *arrE = forPeriods?[Shared PrayerTimesLabelEnglishPeriod]:[Shared PrayerTimesLabelEnglish]; 
    NSMutableArray *arrAE = forPeriods?[Shared PrayerTimesLabelArabicEnglishPeriod]:[Shared PrayerTimesLabelArabicEnglish]; 
    
    int prayerNameOption = -1;
    
    if (settings._prayerNamesDisplayOptions==0)
    {
        prayerNameOption=4;
    }
    else 
    {
        prayerNameOption = settings._prayerNamesDisplayOptions;
    }
    
    if (prayerNameOption==1)
    {
        str = [arrE objectAtIndex:prayerIndex];
    }
    else if (prayerNameOption==2)
    {
        str = [arrAE objectAtIndex:prayerIndex];
    }
    else if (prayerNameOption==3)
    {
        str = [arrA objectAtIndex:prayerIndex];
        
    }
    else if (prayerNameOption==4)
    {   
        str = [NSString stringWithFormat:@"%@:%@", 
               [arrE objectAtIndex:prayerIndex], 
               [arrA objectAtIndex:prayerIndex]];
    }
    else if (prayerNameOption==5)
    {
        str = [NSString stringWithFormat:@"%@:%@", 
               [arrAE objectAtIndex:prayerIndex], 
               [arrA objectAtIndex:prayerIndex]];
    }
    else 
    {
        
    }
    
    
    return str;
    
}

+(UITableView *)getEventsForDay:(NSDate *)inDate
{
    NSArray *events = [CalendarPeriodsViewController getEventsForADay:inDate];
    NSMutableArray *prayertImes = [PrayerFactory getPrayerTimesForADate:inDate];
    
    CalendarListViewController *dayView = [[[CalendarListViewController alloc] initWithNibName:@"CalendarListViewController" bundle:nil andWithCurDate:inDate andEventList:events andPrayerTimes:prayertImes] autorelease];
    
    UIView *view = [[[UIView alloc] init] autorelease];
    [view addSubview:dayView.view];
    
    return dayView.TableViewList;
}


+(NSMutableArray *) getSelectedCalendars
{
    NSMutableArray *cals = [[NSMutableArray alloc] init];
    
    NSArray *calIds = [[Shared getSettings] getCalendars];
    
    for (NSString *calId in calIds)
    {
        if ([calId isEqualToString:@"0"]) 
        {
            continue;
        }
        if (activeStore==nil)
        {
            [Shared getEventStore];
        }
        EKCalendar *_cal = [activeStore calendarWithIdentifier:calId];
        if (_cal==nil)
            continue;
        else 
        {
            [cals addObject:_cal];
        }
        
    }
    return cals;
}

+(NSArray *)getCaledandar
{
     //[[NSMutableArray alloc] initWithArray:[self.curEventStore calendars]];
    //EKEventStore *_eventStpre = [[[EKEventStore alloc] init] autorelease];
    //NSArray *cals = [[NSArray alloc] initWithArray:[_eventStpre calendars]];
    //[_eventStpre release];
    EKEventStore *store= [Shared getEventStore];
    return store==nil?nil:[activeStore calendars];
}

+(EKCalendar *)getDefaultCalendar
{
    //EKEventStore *_eventStpre = [[EKEventStore alloc] init];
    EKCalendar *_cal = [activeStore defaultCalendarForNewEvents];
   // [_eventStpre release];
    return _cal;
}

+(NSArray *)DaysOfTheWeek
{
    return [[NSArray alloc] initWithObjects: @"Sunday", @"Monday",@"Tuesday", @"Wednesday", @"Thursday", @"Friday", @"Satuarday", nil];
}

+(void)setCommonColor:(UIColor *)color
{   
    commonColor = color;
}

+(UIColor *)getCommonColor
{
    return commonColor;
}

+(id)searchInArrayWithPred:(NSMutableArray *)anArray:(NSString *)predicateFormat
{
    NSLog(@"predicateFormat=%@ count=%i", predicateFormat, [anArray count]);
	NSPredicate *_anyPred = [NSPredicate predicateWithFormat:predicateFormat];
	NSArray *_retArray = [anArray filteredArrayUsingPredicate:_anyPred];
	
	if ([_retArray count]>0)
		return [_retArray objectAtIndex:0];
	
	return nil;
}

+(NSArray *)convertGeorgianToHijr:(NSDate *)inDate
{
    // Create a Gregorian Calendar
    NSCalendar *gregorianCalendar = [[NSCalendar alloc] initWithCalendarIdentifier:NSGregorianCalendar];
    
    // Set up components of a Gregorian date
    NSDateComponents *gregorianComponents = [[NSDateComponents alloc] init];
    
    gregorianComponents.day = [inDate dateAtStartOfDay].day;
    gregorianComponents.month = [inDate dateAtStartOfDay].month;
    gregorianComponents.year = [inDate dateAtStartOfDay].year;
    
    // Create the date
    NSDate *date = [gregorianCalendar dateFromComponents:gregorianComponents];
    
    [gregorianComponents release];
    [gregorianCalendar release];
    
    
    // Then create an Islamic calendar
    NSCalendar *hijriCalendar = [[NSCalendar alloc] initWithCalendarIdentifier:NSIslamicCivilCalendar];
    
    // And grab those date components for the same date
    NSDateComponents *hijriComponents = [hijriCalendar components:(NSDayCalendarUnit |
                                                                   NSMonthCalendarUnit |
                                                                   NSYearCalendarUnit)
                                                         fromDate:date];
    
    
    NSLog(@"[In Hijri calendar ->] Day: %i, Month: %i, Year:%i",
          [hijriComponents day],
          [hijriComponents month],
          [hijriComponents year]);
    
    [hijriCalendar release];
    NSArray *retDate = [[NSArray alloc]
                            initWithObjects:[Shared toString:[hijriComponents day]],
                                            [Shared toString:[hijriComponents month]],
                                            [Shared toString:[hijriComponents year]], nil];
    return retDate;
}

+(NSString *)toString:(int)value
{
    return  [NSString stringWithFormat:@"%i", value];
}


@end
