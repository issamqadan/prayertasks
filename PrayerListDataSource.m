//
//  PrayerListDataSource.m
//  Guided Cal
//
//  Created by Issam Qadan on 5/9/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import "PrayerListDataSource.h"
#import "CalendarPeriodsViewController.h"

static int CELL_HEADER_HEIGHT = 22.0f;

@implementation PrayerListDataSource

@synthesize inDate, allEvents, allEventsGrouped, prayerTimes, prayerSections;
@synthesize delegate;

-(id)initWithDate:(NSDate *)_date andWithPrayerTimes:(NSMutableArray *)_prayerTimes andWithEvents:(NSArray *)_events
{
    self = [super init];
    if (self) 
    {
        self.allEvents = _events;
        self.prayerTimes = _prayerTimes;
        self.inDate = _date;
        
        self.prayerSections = [[Shared getPrayerLabels] componentsSeparatedByString:@","];
        self.allEventsGrouped = [[NSMutableArray alloc] init];
    }
    return self;
}

-(UIView *)getSectionViewForIndexSection:(int)section
{
    UIView *__headerView = [[[UIView alloc] initWithFrame:CGRectMake(0, 0, 320.0f, CELL_HEADER_HEIGHT)] autorelease];
    
    UILabel *_prayerName = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, 120.0f, CELL_HEADER_HEIGHT)];
    UILabel *_prayerTime = [[UILabel alloc] initWithFrame:CGRectMake(120, 0, 100, CELL_HEADER_HEIGHT)];
    UILabel *_prayerNameA = [[UILabel alloc] initWithFrame:CGRectMake(220, 0, 100.0, CELL_HEADER_HEIGHT)];
    
    __headerView.backgroundColor = [UIColor colorWithPatternImage:[UIImage imageNamed:@"secheaderbg.png"]];//scrollViewTexturedBackgroundColor];
    __headerView.layer.borderColor = [UIColor blackColor].CGColor;
    __headerView.layer.borderWidth = 0.5f;
    
    
    if (section>0)
    {
        _prayerName.shadowColor = [UIColor darkGrayColor];
        _prayerTime.shadowColor = [UIColor darkGrayColor];
        _prayerNameA.shadowColor = [UIColor darkGrayColor];
        
        _prayerName.textColor = [UIColor whiteColor];//[self._txtColor objectAtIndex:section-1];
        _prayerTime.textColor = [UIColor whiteColor];//[self._txtColor objectAtIndex:section-1];
        _prayerNameA.textColor = [UIColor whiteColor];
        
        _prayerTime.font =  [UIFont fontWithName:@"Helvetica-Bold" size:16.0f];
        _prayerName.font =  [UIFont fontWithName:@"Helvetica-Bold" size:16.0f];
        _prayerNameA.font =  [UIFont fontWithName:@"Helvetica-Bold" size:16.0f];
        
        _prayerTime.textAlignment = UITextAlignmentLeft;
        _prayerName.textAlignment = UITextAlignmentLeft;
        _prayerNameA.textAlignment = UITextAlignmentRight;
        
        _prayerTime.text = [NSString stringWithFormat:@"%@",[[self.prayerTimes objectAtIndex:section-1] toString]];
        _prayerName.backgroundColor = [[UIColor alloc] initWithRed:0.5 green:0.5 blue:0.5 alpha:0.5f];//[self._colors objectAtIndex:section-1];
        _prayerTime.backgroundColor =  [[UIColor alloc] initWithRed:0.5 green:0.5 blue:0.5 alpha:0.5f];//[self._colors objectAtIndex:section-1];
        _prayerName.text = [NSString stringWithFormat:@" %@", [self.prayerSections objectAtIndex:section]];
        _prayerNameA.backgroundColor = [[UIColor alloc] initWithRed:0.5 green:0.5 blue:0.5 alpha:0.5f];
        
        //_prayerNameA.text = [NSString stringWithFormat:@" %@", [[Shared PrayerTimesLabelArabic] objectAtIndex:section-1]];
        
        if (section==0)
        {
            _prayerName.text = [NSString stringWithFormat:@" %@", [self.prayerSections objectAtIndex:section]];
        }
        else 
        {
            NSArray *prayerTitle = [[Shared getPrayerTitles:section-1 :NO] componentsSeparatedByString:@":"];
            
            if ([prayerTitle count]>1)
            {
                _prayerNameA.text = [NSString stringWithFormat:@" %@",[prayerTitle objectAtIndex:1]];
                _prayerName.text = [NSString stringWithFormat:@" %@",[prayerTitle objectAtIndex:0]];
            }
            else 
            {
                SavedSettings *settings = [Shared getSettings];
                if (settings._prayerNamesDisplayOptions==3)
                {
                    _prayerNameA.text = [NSString stringWithFormat:@" %@",[prayerTitle objectAtIndex:0]];
                    _prayerName.text = @"";
                }
                else 
                {
                    _prayerName.text = [NSString stringWithFormat:@" %@",[prayerTitle objectAtIndex:0]];
                    _prayerNameA.text = @"";
                }
            }
            
        }
    }
    else
    {
        _prayerName.textColor = [[UIColor alloc] initWithRed:0.66 green:0.65 blue:0.54 alpha:1.0f];//[UIColor whiteColor];//[self._txtColor objectAtIndex:section-1];
        _prayerNameA.textColor = [[UIColor alloc] initWithRed:0.66 green:0.65 blue:0.54 alpha:1.0f];
        _prayerTime.textColor = [[UIColor alloc] initWithRed:0.66 green:0.65 blue:0.54 alpha:1.0f];//[UIColor whiteColor];//[self._txtColor objectAtIndex:section-1];
        
        _prayerTime.font =  [UIFont fontWithName:@"Helvetica-Bold" size:16.0f];
        _prayerName.font =  [UIFont fontWithName:@"Helvetica-Bold" size:16.0f];
        _prayerNameA.font =  [UIFont fontWithName:@"Helvetica-Bold" size:16.0f];
        
        _prayerTime.textAlignment = UITextAlignmentLeft;
        _prayerName.textAlignment = UITextAlignmentRight;
        _prayerTime.text = @"12:00 am";
        //_prayerName.text = @"12:";
        _prayerName.backgroundColor = [[UIColor alloc] initWithRed:0.95 
                                                             green:0.90 
                                                              blue:0.85 
                                                             alpha:1.00];
        _prayerNameA.backgroundColor = [[UIColor alloc] initWithRed:0.95 
                                                             green:0.90 
                                                              blue:0.85 
                                                             alpha:1.00];//[[UIColor alloc] initWithRed:0.30 green:0.15 blue:0.00 alpha:0.75f];
        _prayerTime.backgroundColor = [[UIColor alloc] initWithRed:0.95 
                                                             green:0.90 
                                                              blue:0.85 
                                                             alpha:1.00];//[[UIColor alloc] initWithRed:0.30 green:0.15 blue:0.00 alpha:0.75f];    
    }
    
    [__headerView addSubview:_prayerTime];
    [__headerView addSubview:_prayerName];
    [__headerView addSubview:_prayerNameA];
    [_prayerName release];
    [_prayerTime release];
    
    return __headerView;
    
}

-(void)setupEventPrayerList
{
    [self.allEventsGrouped removeAllObjects];
    //self.eventListNight = [self getEventsAfterPrayer:-1];
    
    [self.allEventsGrouped addObject:[self getEventsAfterPrayer:-1]];
    
    for (int i= 0; i<[self.prayerTimes count]-1;i++)
    {
        NSArray *eventsAfterCurrentPrayer =[self getEventsAfterPrayer:i];
        //if ([eventsAfterCurrentPrayer count]>0)
        //{
        [self.allEventsGrouped addObject:eventsAfterCurrentPrayer];
        //}
        //else 
        //{
        //    continue;
        //}
    }
    
    [self.delegate refreshTable:self];
    
    //[self.TableViewList reloadData];
}

-(void)updateList:(NSDate *)_inDate
{
    self.inDate = _inDate;
    
    self.allEvents = [CalendarPeriodsViewController getEventsForADay:[NSDate date]];
    
    self.prayerTimes = [PrayerFactory getPrayerTimesForADate:[NSDate date]];
    
    [self setupEventPrayerList];
}

//prayerIndex = -1 ya3ni midnight
-(NSArray *)getEventsAfterPrayer:(int)prayerIndex
{
    if ([self.allEvents count]==0) 
    {
        return [NSArray array];
    }
    
    MyTime *startPrayerTime = nil;
    MyTime *endPrayerTime = nil;
    
    
    if (prayerIndex == -1) // before fajr from midnight to fajr
    {
        startPrayerTime = nil;//[[MyTime alloc] initWithHour:0 andWithMinutes:0 andWithSeconds:0];
        endPrayerTime = [self.prayerTimes objectAtIndex:0];
    }
    else
    {
        startPrayerTime = [self.prayerTimes objectAtIndex:prayerIndex];
        
        if (prayerIndex==[self.prayerTimes count]-2) // isha to midnight
        {
            endPrayerTime = nil;//[[MyTime alloc] initWithHour:23 andWithMinutes:59 andWithSeconds:59];
        }
        else // the rest
        {
            endPrayerTime = [self.prayerTimes objectAtIndex:prayerIndex+1];
        }
    }
    
    NSDate *_start=nil;//[startPrayerTime getNSDate];
    NSDate *_end =nil;// [endPrayerTime getNSDate];
    
    if (startPrayerTime!=nil)
    {
        _start=[startPrayerTime getNSDate];
    }
    else
    {
        _start = [[endPrayerTime getNSDate] dateAtStartOfDay];
    }
    
    if (endPrayerTime!=nil)
    {
        _end = [endPrayerTime getNSDate];
    }
    else
    {
        _end = [_start dateAtEndOfDay];
        //_end = [_start date];//[[_start addTimeInterval:D_DAY * 1 ] dateAtStartOfDay];
    }
    
    NSLog(@"--> StartTime = %@ prayertime=%@ <-- [%i]", _start, [startPrayerTime toString], prayerIndex);
    NSLog(@"<-- EndTime = %@ prayerTime = %@ --> [%i]", _end, [endPrayerTime toString], prayerIndex);
    
    /*NSPredicate *predicate = [self.eventStore predicateForEventsWithStartDate:_start 
     endDate:_end 
     calendars:nil]; 
     
     // Fetch all events that match the predicate.
     NSArray *events = [self.eventStore eventsMatchingPredicate:predicate];*/
    
    
    NSPredicate *predicate = [NSPredicate predicateWithFormat:@"startDate>=%@ AND startDate<%@", _start, _end];
    NSArray *curEventList = [self.allEvents filteredArrayUsingPredicate:predicate];
    
    
    
    return curEventList;
}



@end
