//
//  CalendarPeriodsViewController.m
//  Prayer Tasks
//
//  Created by Issam Qadan on 11/3/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import "CalendarPeriodsViewController.h"
#import "PrayerPeriodBlock.h"
#import "MyDate.h"
#import "MyTime.h"
#import "CalculationMethod.h"
#import "UIButton+EventButton.h"

@implementation CalendarPeriodsViewController

@synthesize _allCalendar, eventBlocks, delegate, eventsList, eventStore, defaultCalendar, curDate, allCalendars;

- (void)dealloc 
{
	[self.eventStore release];
	[self.eventsList release];
	[self.defaultCalendar release];
    [self.eventBlocks release];
    [self.curDate release];
    [self.allCalendars release];
    
	[super dealloc];
}

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) 
    {
        if (self.eventStore==nil)
        {
            //self.eventStore = [Shared getEventStore];
            self.eventStore = [Shared getEventStore];//[[EKEventStore alloc] init];
            //[Shared setEventStore:self.eventStore];
        }
        /*else
        {
            self.eventStore = [Shared getEventStore];
        }*/
        
        //self.defaultCalendar = [self.eventStore defaultCalendarForNewEvents];
        //self.allCalendars = [self.eventStore calendars];
        //self.eventStore = [[EKEventStore alloc] init];
        
        //self.eventsList = [[NSMutableArray alloc] initWithArray:0];
        
    }
    return self;
}

-(void)viewDidLoad
{
    [super viewDidLoad];
    
    
    
    //[self _addEventsBlocks];
}

-(void)addEventsBlocks:(NSDate *)inDate
{
    self.curDate = inDate;
    [self _addEventsBlocks];
    
}

-(void)_addEventsBlocks
{
    [self _clearEventsBlocks];
    
    self._allCalendar = YES;
    // Custom initialization
    
    /*if (self.eventStore==nil)
    {
        self.eventStore = [[EKEventStore alloc] init];
    }*/
    
    //if (self.eventsList == nil)
    //{
    self.eventsList = [[NSMutableArray alloc] initWithArray:0];
    //}
    
    // Get the default calendar from store.
    //self.eventStore = [Shared getEventStore];
    self.defaultCalendar = [self.eventStore defaultCalendarForNewEvents];
    self.allCalendars = [self.eventStore calendars];
    
    [self.eventsList addObjectsFromArray:[self fetchEventsForADay:self.curDate]];
    
    NSMutableArray *allDayEvents = [[NSMutableArray alloc] init];
    for (EKEvent *curEvent in self.eventsList)
    {
        NSLog(@"\n---------------------->>>>>>>>>>> Title=%@ \nEvent lenght = %i", curEvent.title, [curEvent.eventIdentifier length]);
        if (curEvent.allDay)
        {
            [allDayEvents addObject:curEvent];
            continue;
        }
        
        MyTime *myStartTime = [[MyTime alloc] initWithNSDate:curEvent.startDate];
        myStartTime.onMyDate = [[MyDate alloc] initWithDate:curEvent.startDate];
        MyTime *myEndTime = [[MyTime alloc] initWithNSDate:curEvent.endDate];
        myEndTime.onMyDate = [[MyDate alloc] initWithDate:curEvent.endDate];
        
        PrayerPeriodBlock *_eventBlock = [[PrayerPeriodBlock alloc] initWithStartPrayer:myStartTime andWithEndTime:myEndTime];
        
        _eventBlock.eventID = curEvent.eventIdentifier;
        
        _eventBlock.fWidth = self.view.frame.size.width - 5;
        _eventBlock.fScale = 1.0;
        _eventBlock.fxLocation = 5;
        _eventBlock.curDate = self.curDate;
        [_eventBlock setupBlock];
        
        UIButton *btn = [[UIButton alloc] initWithFrame:_eventBlock.blockRect];//[UIButton buttonWithType:UIButtonTypeCustom];
        //btn.frame = _eventBlock.blockRect;
       // [btn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        
        //UIButton *btn = [[UIButton alloc] initWithFrame:_eventBlock.blockRect];
        
        btn.tag = [self.eventsList indexOfObject:curEvent];
        
        [btn addTarget:self action:@selector(editEvent:) forControlEvents:UIControlEventTouchUpInside];
        
        UIColor *blockBGColor = [[UIColor alloc] initWithCGColor:curEvent.calendar.CGColor];
        [btn setTitleColor:blockBGColor forState:UIControlStateNormal];
        
        [btn setBackgroundColor:[blockBGColor colorWithAlphaComponent:0.40f]];//[blockBGColor colorWithAlphaComponent:0.75]];

        /*[btn setBackgroundColor:[blockBGColor colorWithAlphaComponent:0.60]];/*[[UIColor alloc] initWithRed:0.2 
                                                       green:0.22
                                                        blue:0.21
                                                       alpha:0.95]];*/
        
        NSString *startLabel = curEvent.startDate.toString;//[NSString stringWithFormat:@"%i:%i", curEvent.startDate.hour, curEvent.startDate.minute];
        NSString *endLabel = curEvent.endDate.toString;//[NSString stringWithFormat:@"%i:%i", curEvent.endDate.hour, curEvent.endDate.minute];
        
        //[btn.titleLabel setMultipleTouchEnabled:YES];
        //btn.titleLabel.numberOfLines = (int)((btn.frame.size.height)/25);
        //btn.titleLabel.textAlignment = UITextAlignmentLeft;
        //btn.tintColor = [UIColor darkGrayColor];
        //btn.titleLabel.font = [UIFont fontWithName:@"Helvetica" size:12.0f];//[UIFont boldSystemFontOfSize:12.0f];//[UIFont fontWithName:@"ArialMT" size:14.0f];
        
        
        //NSString *blockLabel = [NSString stringWithFormat:@"%@ - %@\n%@", startLabel, endLabel, curEvent.title, curEvent.location];
        
        NSString *locStr = @"";
        
        if (curEvent.location != nil)
            locStr = curEvent.location;
        
        //NSString *blockLabel = [NSString stringWithFormat:@"%@\n%@", curEvent.title, locStr];
        
        
        [btn setupButton:curEvent.title description:locStr];
        
        NSLog(@"@@@@@ -------- Event ID = %@", curEvent.eventIdentifier);
        
        PrayerEvent *prayer = [[PrayerEvent alloc] initWithString:curEvent.eventIdentifier];
        
        if (prayer!=nil)
        {
            [btn makePrayerIcon:prayer.prayerIndex];
        }
        
        /*if (curEvent.status == EKEventStatusNone)
        {
            [btn setButtonBackgroundColor:[UIColor grayColor]];
        }
        else if (curEvent.status == EKEventStatusCanceled)
        {
            [btn setButtonBackgroundColor:[UIColor lightGrayColor]];
        }*/
        
        //[btn setTitle:blockLabel forState:UIControlStateNormal];
        //[btn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        //[btn setTitleShadowColor:[UIColor blackColor] forState:UIControlStateNormal];
       // [btn setBackgroundImage:[UIImage imageNamed:@"eventBtn.png"] forState:UIControlStateNormal];
        /*[btn setTitleColor:blockBGColor forState:UIControlStateNormal];/*[[UIColor alloc] initWithRed:0.9 
                                                  green:0.92
                                                   blue:0.91
                                                  alpha:1.0] forState:UIControlStateNormal];*/
        
        btn.layer.cornerRadius = 5.0f;
        btn.layer.borderWidth = 1.5f;
        
        
        
        btn.layer.borderColor = blockBGColor.CGColor;/*[[[UIColor alloc] initWithRed:0.30 
                                                        green:0.32
                                                         blue:0.31
                                                        alpha:1.0] CGColor];*/
        /*btn.layer.cornerRadius = 8.0f;
        btn.layer.masksToBounds = NO;
        btn.layer.borderWidth = 1.0f;
        
        btn.layer.shadowColor = blockBGColor.CGColor;
        btn.layer.shadowOpacity = 0.8;
        btn.layer.shadowRadius = 3;
        btn.layer.shadowOffset = CGSizeMake(3.0f, 3.0f);
         */
       /* [self addDropShaddow:btn
                            :blockBGColor]; */
        
        /*NSArray *_colors = [[NSArray alloc] initWithObjects:(id)[[UIColor whiteColor] CGColor],
                            (id)[[UIColor blackColor] CGColor],
                            (id)[[UIColor blackColor] CGColor], nil];
        
        [btn.layer insertSublayer:[CalculationMethod getGradient:btn.bounds :_colors :0.35f :btn.layer.cornerRadius] atIndex:0]; */
        
        //NSArray *_bgLayerColor = [[NSArray alloc] initWithObjects:(id)[[UIColor blackColor] CGColor], (id)[[UIColor darkGrayColor] CGColor] ,nil];
        //[btn.layer insertSublayer:[CalculationMethod getGradient:btn.frame :_bgLayerColor :0.5f :btn.layer.cornerRadius] atIndex:1];
        
       // [btn updateEventStatus:curEvent];
        
        [self.view addSubview:btn];
        [self.eventBlocks addObject:btn];
        [btn release];
        [_eventBlock release];
        //[self.view bringSubviewToFront:btn];
        //
    }
    [self _makeEventsFit];
    // let's resize
}

-(void)addDropShaddow:(id)sender:(UIColor *)shaddowColor
{
    UIButton *btn = sender;
    
    btn.layer.cornerRadius = 8.0f;
    btn.layer.masksToBounds = NO;
    btn.layer.borderWidth = 1.0f;
    
    btn.layer.shadowColor = shaddowColor.CGColor;
    btn.layer.shadowOpacity = 0.8;
    btn.layer.shadowRadius = 2;
    btn.layer.shadowOffset = CGSizeMake(2.0f, 2.0f);
}

-(UIButton *)getEventBtn:(NSString *)eventID
{
    EKEvent *event = [self fetchEventForEventID:eventID withEventDate:self.curDate];
    int index = [self.eventsList indexOfObject:event];
    
    return [self.eventBlocks objectAtIndex:index];
}

-(void)editEvent:(id)sender
{
    UIButton *btn = sender;
    int EventIndex = btn.tag;
    EKEvent *curEvent = [self.eventsList objectAtIndex:EventIndex];
    [self.delegate didSelectAnEventForEdit:curEvent withBtn:btn];
}

-(void)_makeEventsFit
{
    for (UIButton *btn in self.view.subviews)
    {
        NSMutableArray *matchBtns = [self getBtnsInRange:btn];
        
        if (matchBtns!=nil && [matchBtns count]!=0)
        {
            //float curY = btn.frame.origin.y;
            //float curHeight = btn.frame.size.height;
            float curX = btn.frame.origin.x;
            
            int count = [matchBtns count];
            float resizedWidth = btn.frame.size.width / count;
            int activeBtn = 0;
            
            for (UIButton *newBtn in matchBtns)
            {
                newBtn.frame = CGRectMake((activeBtn * resizedWidth) + curX, newBtn.frame.origin.y, resizedWidth, newBtn.frame.size.height);
                [newBtn autoSize];
               // [newBtn addDropShadow];
                //[btn setBackgroundImage:[UIImage imageNamed:@"eventBtn.png"] forState:UIControlStateNormal];
                //CALayer *layer = [[newBtn.layer sublayers] objectAtIndex:0];
                //layer.frame = newBtn.frame;
                activeBtn++;
                
                //newBtn.layer.frame = newBtn.bounds;
            }
        }
    }
}

-(NSMutableArray *)getBtnsInRange:(id)sender
{
    UIButton *targetBtn = sender;
    
    NSMutableArray *foundArray = [[[NSMutableArray alloc] init ] autorelease];
    
    for (UIButton *btn in self.view.subviews)
    {
        NSString *str = [btn titleForState:UIControlStateDisabled];
        
        if (![str isEqualToString:@"9876"] && btn.frame.origin.y >= targetBtn.frame.origin.y && btn.frame.origin.y < (targetBtn.frame.origin.y + targetBtn.frame.size.height))
        {
            //btn.tag = 9876;
            [btn setTitle:@"9876" forState:UIControlStateDisabled];
            [foundArray addObject:btn];
        }
        
        /*if (btn.frame.origin.y >= targetBtn.frame.origin.y && btn.frame.origin.y <= (targetBtn.frame.origin.y + targetBtn.frame.size.height))
        {
            //btn.tag = 9876;
            [foundArray addObject:btn];
        }
        */
        
    }
    
    return [foundArray count]==0?nil:foundArray;
    
}

-(void)_clearEventsBlocks
{
    for (UIButton *btn in [self.view subviews])
    {
        [btn removeFromSuperview];
    }
}

- (void)didReceiveMemoryWarning
{
    // Releases the view if it doesn't have a superview.
    [super didReceiveMemoryWarning];
    
    // Release any cached data, images, etc that aren't in use.
}

// Fetching events happening in the next 24 hours with a predicate, limiting to the default calendar 
- (NSArray *)fetchEventsForToday 
{	
	/*NSDate *startDate = [[NSDate date] dateAtStartOfDay];
	
	// endDate is 1 day = 60*60*24 seconds = 86400 seconds from startDate
	NSDate *endDate = [NSDate dateWithTimeIntervalSinceNow:D_DAY];
	
	// Create the predicate. Pass it the default calendar.
	NSArray *calendarArray = [NSArray arrayWithObject:defaultCalendar];
	NSPredicate *predicate = [self.eventStore predicateForEventsWithStartDate:startDate endDate:endDate 
                                                                    calendars:calendarArray]; 
	
	// Fetch all events that match the predicate.
	NSArray *events = [self.eventStore eventsMatchingPredicate:predicate];
    
	return events;
     */
    return ([self fetchEventsForADay:[[NSDate date] dateAtStartOfDay]]);
}

+(NSArray *)getEventsForADay:(NSDate *)aDay
{
    CalendarPeriodsViewController *_calVC = [[[CalendarPeriodsViewController alloc] initWithNibName:@"CalendarPeriodsViewController" bundle:nil] autorelease];
    _calVC._allCalendar = YES;
    
    return [_calVC fetchEventsForADay:aDay];
}

-(NSArray *)fetchEventsForADay:(NSDate *)aDay
{
    NSDate *startDate = [aDay dateAtStartOfDay];
	
	// endDate is 1 day = 60*60*24 seconds = 86400 seconds from startDate
    NSDate *endDate = [startDate dateByAddingTimeInterval:D_DAY];
	//NSDate *endDate = [NSDate dateWithTimeIntervalSinceNow:D_DAY];
	
	// Create the predicate. Pass it the default calendar.
	NSArray *calendarArray = nil;
    
    if (self._allCalendar)
    {
        calendarArray = [self getSelectedCalendars];//nil;//self.allCalendars;
    }
    else
    {
        calendarArray = [NSArray arrayWithObject:[self.eventStore defaultCalendarForNewEvents]];
    }
    if (calendarArray==nil) return nil;
	NSPredicate *predicate = [self.eventStore predicateForEventsWithStartDate:startDate endDate:endDate 
                                                                    calendars:calendarArray]; 
	
	// Fetch all events that match the predicate.
	NSArray *events = [self.eventStore eventsMatchingPredicate:predicate];
    
	return events;
    
}

-(NSMutableArray *) getSelectedCalendars
{
    //return [Shared getSelectedCalendars];
    NSMutableArray *cals = [[NSMutableArray alloc] init];
    
    NSArray *calIds = [[Shared getSettings] getCalendars];
    
    for (NSString *calId in calIds)
    {
        if ([calId isEqualToString:@"0"]) 
        {
            continue;
        }
        EKCalendar *_cal = [self.eventStore calendarWithIdentifier:calId];
        if (_cal==nil)
            continue;
        else 
        {
            [cals addObject:_cal];
        }
        
    }
    return cals;
}

- (EKEvent *)fetchEventForEventID:(NSString *)eventID withEventDate :(NSDate *)eDate
{
    NSArray *events = [self fetchEventsForADay:eDate];
    
    NSPredicate *predicate = [NSPredicate predicateWithFormat:[NSString stringWithFormat:@"eventIdentifier=%@", eventID]];
    
    NSArray *searchResults = [events filteredArrayUsingPredicate:predicate];
    return [searchResults objectAtIndex:0];
    //ekevent.eventIdentifier    
}

-(NSArray *)fetchEventsForADayAndTitle:(NSDate *)aDay andTitle:(NSString *)eventTitle
{
    NSDate *startDate = [aDay dateAtStartOfDay];
	
	// endDate is 1 day = 60*60*24 seconds = 86400 seconds from startDate
    NSDate *endDate = [startDate dateByAddingTimeInterval:D_DAY];
	//NSDate *endDate = [NSDate dateWithTimeIntervalSinceNow:D_DAY];
	
	// Create the predicate. Pass it the default calendar.
	NSArray *calendarArray = nil;
    
    if (self._allCalendar)
    {
        calendarArray = nil;//self.allCalendars;
    }
    else
    {
        calendarArray = [NSArray arrayWithObject:defaultCalendar];
    }
	NSPredicate *predicate = [self.eventStore predicateForEventsWithStartDate:startDate endDate:endDate 
                                                                    calendars:calendarArray]; 
	
	// Fetch all events that match the predicate.
	NSArray *events = [self.eventStore eventsMatchingPredicate:predicate];
    
	return events;
    
}

#pragma mark - View lifecycle



- (void)viewDidUnload
{
    [super viewDidUnload];
    // Release any retained subviews of the main view.
    // e.g. self.myOutlet = nil;
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation
{
    // Return YES for supported orientations
    return (interfaceOrientation == UIInterfaceOrientationPortrait);
}

@end
