//
//  PrayerEvent.m
//  Guided Cal
//
//  Created by Issam Qadan on 3/20/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import "PrayerEvent.h"

static int INDEX_PRAYER=0;
static int INDEX_BEFOREORAFTER=1;
static int INDEX_DURATION=2;
static int INDEX_GAPAMOUNT=3;
static int INDEX_REPEAT=4;
static int INDEX_ALERT=5;
static NSString *SEPERATOR=@"##";
static NSString *PE_EXT=@"PE_";

@implementation PrayerEvent

@synthesize eventId;
@synthesize prayerIndex;
@synthesize beforeOrAfter;
@synthesize duration;
@synthesize gapAmount;
@synthesize eventString;
@synthesize m_alertOption;
@synthesize m_repeatOption;


-(id)initWithEventId:(NSString *)iniEventID andPrayerIndex:(int)iniPrayerIndex andWithBeforeOrAfter:(int)iniBeforeOrAfter andWithDuration:(int)iniDuration andWithGapAmmount:(int)iniAmount
{
    self = [super init];
    if (self) 
    {
        self.eventId = iniEventID;
        self.prayerIndex = iniPrayerIndex;
        self.beforeOrAfter = iniBeforeOrAfter;
        self.duration = iniDuration;
        self.gapAmount = iniAmount;
        
        [self setPrayerEventString];
        
        //[self savePrayerEvent];
    }
    return self;
}


-(id)initWithString: (NSString *)inEventID
{
    self = [super init];
    if (self) 
    {
        //self.eventString = prayerEventString;
        // Initialization code here.
        // let clean up text 
        //[inEventID stringByReplacingOccurrencesOfString:@"<!ExceptionDate!>"
        /*NSRange range = [inEventID rangeOfString:@"<!ExceptionDate!>"];
         NSRange iniRage = NSMakeRange(0, range.location);
         if (range.length>0)
         {
         self.eventId = [inEventID substringWithRange:iniRage];
         NSLog(@"cool event id =  %@", self.eventId);
         }
         else 
         {
         self.eventId = inEventID;
         }*/
        self.eventId = [Shared trimEventIDFromRepeatText:inEventID];
        
        NSString *_key=[NSString stringWithFormat:@"%@%@", PE_EXT, self.eventId];
        
        NSUserDefaults *prefs = [NSUserDefaults standardUserDefaults];
        
        if ([prefs objectForKey:_key]!=nil)
        {
            self.eventString = [prefs objectForKey:_key];
        }
        else // it's not a prayer event 
        {
            return nil;
        }
        
        EKEventStore *_eventStore = [Shared getEventStore];//[[EKEventStore alloc] init];
        EKEvent *_event = [_eventStore eventWithIdentifier:self.eventId];
        
        if (_event==nil)
        {
            [prefs removeObjectForKey:_key];
            [prefs synchronize];
            return nil;
        }
        
        NSArray *pesArray = [self.eventString componentsSeparatedByString:SEPERATOR];
        
        //self.eventId = [pesArray objectAtIndex:INDEX_EVENTID];
        self.prayerIndex =[[pesArray objectAtIndex:INDEX_PRAYER] intValue];
        self.beforeOrAfter =[[pesArray objectAtIndex:INDEX_BEFOREORAFTER] intValue];
        self.duration =[[pesArray objectAtIndex:INDEX_DURATION] intValue];
        self.gapAmount = [[pesArray objectAtIndex:INDEX_GAPAMOUNT] intValue];
        self.m_repeatOption = [[pesArray objectAtIndex:INDEX_REPEAT] intValue];
        self.m_alertOption = [[pesArray objectAtIndex:INDEX_ALERT] intValue];
    }
    
    return self;
}

+(PrayerEvent *)getEventFromString:(NSString *)eventID:(NSString *)eventString
{
    NSArray *pesArray = [eventString componentsSeparatedByString:SEPERATOR];
    
    PrayerEvent *pe = [[[PrayerEvent alloc] initWithEventId:eventID 
                                            andPrayerIndex:[[pesArray objectAtIndex:INDEX_PRAYER] intValue]
                                      andWithBeforeOrAfter:[[pesArray objectAtIndex:INDEX_BEFOREORAFTER] intValue] 
                                           andWithDuration:[[pesArray objectAtIndex:INDEX_DURATION] intValue] 
                                         andWithGapAmmount:[[pesArray objectAtIndex:INDEX_GAPAMOUNT] intValue]] autorelease];
    pe.m_repeatOption = [[pesArray objectAtIndex:INDEX_REPEAT] intValue];
    pe.m_alertOption = [[pesArray objectAtIndex:INDEX_ALERT] intValue];
    pe.eventString = eventString;
    
    return pe;
}

-(void)deletePrayerEvent
{
    NSUserDefaults *prefs = [NSUserDefaults standardUserDefaults];
    NSString *_key=[NSString stringWithFormat:@"%@%@", PE_EXT, self.eventId];
    [prefs removeObjectForKey:_key];
    [prefs synchronize];
}

-(void)savePrayerEvent
{
    [self setPrayerEventString];
    
    NSUserDefaults *prefs = [NSUserDefaults standardUserDefaults];
    NSString *_key=[NSString stringWithFormat:@"%@%@", PE_EXT, self.eventId];
    [prefs removeObjectForKey:_key];
    [prefs synchronize];
    
    [prefs setObject:self.eventString forKey:_key];
    [prefs synchronize];
}

-(void)setPrayerEventString
{
    self.eventString  = [NSString stringWithFormat:@"%i%@%i%@%i%@%i%@%i%@%i", self.prayerIndex, SEPERATOR, self.beforeOrAfter, SEPERATOR, self.duration, SEPERATOR, self.gapAmount, SEPERATOR, self.m_repeatOption, SEPERATOR, self.m_alertOption];
}

-(NSString *)toString
{
    NSString *_str = [NSString stringWithFormat:@"%@\n%i\n%i\n%i\n%i\n%i\n%i", self.eventId, self.prayerIndex, self.beforeOrAfter, self.duration, self.gapAmount, self.m_repeatOption, self.m_alertOption];
    return _str;
}

+(NSMutableArray *)getAllPrayerEvents
{
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    NSArray *keys = [[[defaults dictionaryRepresentation] allKeys] copy];
    NSMutableArray *_prayerEventList = [[NSMutableArray alloc]init];
    for(NSString *key in keys) 
    {
        if([key hasPrefix:PE_EXT]) 
        {
            NSString *eventId = [key stringByReplacingOccurrencesOfString:PE_EXT withString:@""];
            
            NSString *eventString = [defaults objectForKey:key];
            PrayerEvent *_pe = [PrayerEvent getEventFromString:eventId:eventString];
            
            if ([[Shared getEventStore] eventWithIdentifier:eventId]==nil)
            {
                [_pe deletePrayerEvent];
                continue;
            }
            //[defaults removeObjectForKey:key];
            [_prayerEventList addObject:_pe];
        }
    }
    [keys release];
    return _prayerEventList;
}

@end
