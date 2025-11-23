//
//  MonthViewController.m
//  Guided Cal
//
//  Created by Issam Qadan on 11/23/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import "MonthViewController.h"
#import "MyDate.h"
#import "RootViewController.h"
#import "CalendarPeriodsViewController.h"


static int CELL_HEADER_HEIGHT = 22.0f;

#define OVERLAY_COLOR [[UIColor alloc] initWithRed:0.3 green:0.2 blue:0.1 alpha:0.00]
#define DAYLABEL_TEXT_COLOR [[UIColor alloc] initWithRed:0.95 green:0.75 blue:0.55 alpha:0.5]

#define DAY_COLOR [[UIColor alloc] initWithRed:0.2 green:0.1 blue:0.00 alpha:0.0f]
#define CAL_BG_COLOR [[UIColor alloc] initWithRed:0.3 green:0.2 blue:0.1 alpha:1.0f]
#define CAL_TXT [[UIColor alloc] initWithRed:0.90f green:0.85f blue:0.80f alpha:1.0f]
#define BTN_BORDERCOLOR [[UIColor alloc] initWithRed:0.3 green:0.15 blue:0.0 alpha:1.0f]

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

@implementation MonthViewController

@synthesize btnActionMenu, btnGoToToday, _activeEventStore, thisMonthEventList, eventListGroupByPrayerSource, _prevBtnImg, _preBtn, _prevIndex, imgView, _topBar, _btnNext, _btnPrev, switcher, bar, activeCalPVC, delegate, btnDay, monthScroller, pageNextNagigationRecognizer, pagePrevNagigationRecognizer, curDate, events, eventsTable;

-(void)dealloc
{
    [self.imgView release];
    [self._topBar release];
    [self._btnNext release];
    [self._btnPrev release];
    [self.switcher release];
    [self.bar release];
    [self.activeCalPVC release];
    [self.btnDay release];
    [self.monthScroller release];
    [self.pageNextNagigationRecognizer release];
    [self.pagePrevNagigationRecognizer release];
    
    [self.eventListGroupByPrayerSource release];
    [self.thisMonthEventList release];
    [self._activeEventStore release];
    
    
    [super dealloc];
}

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) 
    {
        // Custom initialization
        /*self.events = [CalendarPeriodsViewController getEventsForADay:[NSDate date]];
        
        NSMutableArray *prayerTimes = [PrayerFactory getPrayerTimesForADate:[NSDate date]];
        
        self.eventListGroupByPrayerSource = [[PrayerListDataSource alloc] initWithDate:[NSDate date] andWithPrayerTimes:prayerTimes andWithEvents:self.events];
        self.eventListGroupByPrayerSource.delegate = self;
        [self.eventListGroupByPrayerSource setupEventPrayerList];*/
        //[self refreshEvents:[NSDate date]];
        
    }
    return self;
}

-(id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil andWithPrevIndex:(int)prevIndex andWithActiveDate:(NSDate *)indate
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) 
    {
        self.curDate = indate;
        [self refreshEvents:self.curDate];
        self.modalTransitionStyle = UIModalTransitionStyleCoverVertical;
        self.modalPresentationStyle = UIModalPresentationPageSheet;
        self._prevIndex  = prevIndex;
    }
    return self;
}

-(void)refreshEvents:(NSDate *)_date
{
    self.events = [CalendarPeriodsViewController getEventsForADay:_date];
    
    NSMutableArray *prayerTimes = [PrayerFactory getPrayerTimesForADate:_date];
    
    self.eventListGroupByPrayerSource = [[PrayerListDataSource alloc] initWithDate:_date andWithPrayerTimes:prayerTimes andWithEvents:self.events];
    self.eventListGroupByPrayerSource.delegate = self;
    [self.eventListGroupByPrayerSource setupEventPrayerList];
}

- (void)didReceiveMemoryWarning
{
    // Releases the view if it doesn't have a superview.
    [super didReceiveMemoryWarning];
    
    // Release any cached data, images, etc that aren't in use.
}

#pragma mark - View lifecycle

BOOL flag;
NSDate* today;
NSDate* currentHighlightDate; 



#pragma mark -
#pragma mark View lifecycle

-(NSMutableArray *)getEventsForAMonth:(NSDate *)startDate :(NSDate *)endDate
{
    //if ([Shared getEventStore]==nil) return nil;
    
    NSPredicate *predicate = [[Shared getEventStore] predicateForEventsWithStartDate:startDate
                                                                             endDate:endDate
                                                                           calendars:[Shared getSelectedCalendars]];
    /*[self.activeCalPVC.eventStore predicateForEventsWithStartDate:startDate 
                                                                                   endDate:endDate
                                                                                 calendars:[Shared getSelectedCalendars]]; */
    
    //[_cals release];
    
    // Fetch all events that match the predicate.
    NSArray *_events = [[Shared getEventStore] eventsMatchingPredicate:predicate];
    
    return [[NSMutableArray alloc] initWithArray:_events];
}

-(NSArray *)getEventsForMonth:(int)month:(int)year
{
    NSDate *_startDate = [[Shared getNSDate:year :month :1] dateAtStartOfDay];
    NSDate *_endDate = [[Shared getNSDate:year :month :[self getNumberOfDaysForAMonth:month :year]] dateAtEndOfDay];
    
    NSPredicate *predicate = [[Shared getEventStore] predicateForEventsWithStartDate:_startDate 
                                                                                   endDate:_endDate
                                                                                 calendars:[Shared getSelectedCalendars]]; 
    NSArray *_events = [[Shared getEventStore] eventsMatchingPredicate:predicate];
    
    NSLog(@"start = %@ end = %@ event count=%i", _startDate, _endDate, [_events count]);
    
    return _events;//[[NSMutableArray alloc] initWithArray:_events];
}


-(void)switchView:(id)sender
{
    self.navigationController.navigationBarHidden = NO;
    self.navigationController.toolbarHidden = NO;
    [self.navigationController popViewControllerAnimated:NO ];
    //[self pop:NO];// completion:<#^(void)completion#>];
    
    UISegmentedControl *_switcher = sender;
    
    if (_switcher.selectedSegmentIndex==0)
    {
        [self.delegate swithToListView:switcher];
    }
    else if (_switcher.selectedSegmentIndex==1)
    {
        [self.delegate swithToDayView:switcher];
    }
    
    self.switcher.selectedSegmentIndex = 2;
}

-(void)animateDateNavigator
{
    float fLoc = self._prevIndex==0?5.0f:5;
    self.imgView.frame = CGRectMake(0, fLoc, 320, 44);
    lblMonth.frame = CGRectMake(0, fLoc+1, 320, 20);
    self.imgView.backgroundColor =[[UIColor alloc] initWithRed:0.1 
                                                         green:0.1 
                                                          blue:0.1 
                                                         alpha:1.0f];
    
    [UIView beginAnimations:@"ShowDPV" context:nil];
    [UIView setAnimationDuration:0.35];
    
    
    self.imgView.backgroundColor = [Shared getTopBarColor];/*[[UIColor alloc] initWithRed:0.40 
                                                         green:0.22 
                                                          blue:0.11 
                                                         alpha:1.0f];*/
    
    self.imgView.frame = CGRectMake(0, 0, 320, 44);
    lblMonth.frame = CGRectMake(0, 6, 320, 20);
    
    [UIView setAnimationCurve:UIViewAnimationCurveEaseIn];
    [UIView commitAnimations];
    
}
- (void)viewDidLoad 
{
    //MainView.layer.borderColor=[UIColor blackColor].CGColor;
    //MainView.layer.borderWidth=0.5f;
    NSLog(@"-> Start Loading Month view for month =%i", [self.curDate month]);
    
    [super viewDidLoad];
    [self animateDateNavigator];
    [self DrawMonth];
    
    [self.switcher removeTarget:self action:@selector(switchView:)forControlEvents:UIControlEventValueChanged];
    
    [self animateDateNavigator];
    //[self.view addSubview:month.view];
    
    self.view.backgroundColor = [Shared getBGColor];//CAL_BG_COLOR;//[[UIColor alloc] initWithRed:0.9 green:0.9 blue:0.9 alpha:1.0f];//UIColorFromRGB(0xfffafa);//[[UIColor alloc] initWithRed:1.0 green:0.95 blue:0.90 alpha:1.0];
    UIColor *_colorOverlay = OVERLAY_COLOR;//[[UIColor alloc] initWithRed:1.0f green:1.0f blue:1.0f alpha:0.00f];
    self.bar.tintColor = [Shared getBottobBarColor];
    
    //self.switcher.selectedSegmentIndex = 2;
    
    /*[self.switcher setTitle:@"List" forSegmentAtIndex:0];
    [self.switcher setTitle:@"Day" forSegmentAtIndex:1];
    [self.switcher setTitle:@"Month" forSegmentAtIndex:2];
    //[self.switcher setTitle:@"Prayer" forSegmentAtIndex:3];*/
    
    
    [self.switcher setImage:[UIImage imageNamed:@"calviewIconList.png"] forSegmentAtIndex:0];
    [self.switcher setImage:[UIImage imageNamed:@"calviewIconDay.png"] forSegmentAtIndex:1];
    [self.switcher setImage:[UIImage imageNamed:@"calviewIconMonth.png"] forSegmentAtIndex:2];
    
    
    //calView.segmentedControlStyle = UISegmentedControlStyleBar;
    self.switcher.frame = CGRectMake(0, 0, 135, self.switcher.frame.size.height);
    
    [self.switcher setWidth:45.0f forSegmentAtIndex:0];
    [self.switcher setWidth:45.0f forSegmentAtIndex:1];
    [self.switcher setWidth:45.0f forSegmentAtIndex:2];
    //[self.switcher setWidth:45.0f forSegmentAtIndex:3];
    


    self.switcher.segmentedControlStyle = UISegmentedControlStyleBar;
    //calView.frame = CGRectMake(0, 0, 170, calView.frame.size.height);
    self.switcher.selectedSegmentIndex = 2;
    self.switcher.tintColor = self.bar.tintColor;
    self.btnActionMenu.tintColor = self.bar.tintColor;
    self._topBar.tintColor = [Shared getCommonColor];
    
    self.imgView.layer.masksToBounds = NO;
    //btn.layer.borderWidth = 1.0f;
    
    self.imgView.layer.shadowColor = [UIColor blackColor].CGColor;
    self.imgView.layer.shadowOpacity = 0.55;
    self.imgView.layer.shadowRadius = 6;
    self.imgView.layer.shadowOffset = CGSizeMake(2.0f, 2.0f);
    
    lblMonth.textColor = [[UIColor alloc] initWithRed:0.95 
                                                            green:0.94 
                                                             blue:0.85 
                                                            alpha:0.75];
    
    [self.switcher addTarget:self action:@selector(switchView:) forControlEvents:UIControlEventValueChanged];
    self.switcher.tintColor = [Shared getViewSwitcherColor];
    self.btnGoToToday.tintColor = [Shared getViewSwitcherColor];
    
    //[btnNext setBackgroundImage:[UIImage imageNamed:@"btnNext.png"] forState:UIControlStateNormal];
    //[btnPre setBackgroundImage:[UIImage imageNamed:@"btnPrev.png"] forState:UIControlStateNormal];
    
    [btnNext addTarget:self action:@selector(nextMonth:) forControlEvents:UIControlEventTouchUpInside];
    [btnPre addTarget:self action:@selector(preMonth:) forControlEvents:UIControlEventTouchUpInside];
    _dayNames = [[NSArray alloc] initWithObjects: @"Sun", @"Mon", @"Tue", @"Wed", @"Thu", @"Fri", @"Sat", nil];
    _monthNames = [[NSArray alloc] initWithObjects: @"January", @"February", @"March", @"April", @"May", @"June", @"July", @"August", @"September", @"October", @"November", @"December", nil];
    
    lblMonth.shadowColor = [UIColor lightGrayColor];
   // lblMonth.textColor = [UIColor whiteColor];
    lblMonth.font = [UIFont boldSystemFontOfSize:22.0f];
    
    if (self.pageNextNagigationRecognizer==nil && [self.view gestureRecognizers].count==0)
	{
		UISwipeGestureRecognizer *nrecognizer = [[UISwipeGestureRecognizer alloc] initWithTarget:self action:@selector(nextMonth:)];
		//UISwipeGestureRecognizerDirectionRight | UISwipeGestureRecognizerDirectionDown |  UISwipeGestureRecognizerDirectionUp
		[nrecognizer setDirection:(UISwipeGestureRecognizerDirectionLeft)];
		[self.view addGestureRecognizer:nrecognizer];
		//self.flashCardRecognizer = recognizer;
		self.pageNextNagigationRecognizer = nrecognizer;
		[nrecognizer release];
	}
	
	if (self.pagePrevNagigationRecognizer==nil && [self.view gestureRecognizers].count==1)
	{
		UISwipeGestureRecognizer *precognizer = [[UISwipeGestureRecognizer alloc] initWithTarget:self action:@selector(preMonth:)];
		//UISwipeGestureRecognizerDirectionRight | UISwipeGestureRecognizerDirectionDown |  UISwipeGestureRecognizerDirectionUp
		[precognizer setDirection:(UISwipeGestureRecognizerDirectionRight)];
		[self.view addGestureRecognizer:precognizer];
		//self.flashCardRecognizer = precognizer;
		self.pagePrevNagigationRecognizer = precognizer;
		[precognizer release];
	}
    
    /*btnNext.titleLabel.font = [UIFont boldSystemFontOfSize:14.0f];
    btnPre.titleLabel.font = [UIFont boldSystemFontOfSize:14.0f];
    
    btnNext.layer.borderWidth = 0.5f;
    btnNext.layer.cornerRadius = 10.0f;
    btnNext.layer.borderColor = [[UIColor darkGrayColor] CGColor];

    btnPre.layer.borderWidth = 0.5f;
    btnPre.layer.cornerRadius = 10.0f;
    btnPre.layer.borderColor = [[UIColor darkGrayColor] CGColor];
    
    [btnNext setBackgroundImage:[UIImage imageNamed:@"btnPressed.png"] forState:UIControlStateHighlighted];
    [btnPre setBackgroundImage:[UIImage imageNamed:@"btnPressed.png"] forState:UIControlStateHighlighted];*/
    
    NSLog(@"Loading the month scroller!");
    
    if (self.monthScroller==nil)
    {
        self.monthScroller = [[MonthStripSelector alloc] initWithCurDate:[NSDate date]];
    }
    self.monthScroller.delegate = self;
    self.monthScroller.view .frame= CGRectMake(0, 215, 320, 40);
    self.monthScroller._pickedMonthColor = self.view.backgroundColor;
    self.monthScroller.view.layer.masksToBounds = NO;
    //btn.layer.borderWidth = 1.0f;
    
    self.monthScroller.view.layer.shadowColor = [[UIColor alloc] initWithRed:0.0f green:0.0f blue:0 alpha:1.0f].CGColor;
    self.monthScroller.view.layer.shadowOpacity = 0.34;
    self.monthScroller.view.layer.shadowRadius = 10;
    self.monthScroller.view.layer.shadowOffset = CGSizeMake(0, 20.0f);
    MainView.backgroundColor = [UIColor clearColor];
    
    [MainView addSubview:self.monthScroller.view];
    //[monthScroller setCurDate:self.curDate];
    //NSLog(@"SELF.curDate in viewLoad = %@", self.curDate);
   // [monthScroller navigateToDate:self.curDate];
    
    //RootViewController *root = [Shared getRootViewController];
    
    /*CalendarListViewController *dayView= [[CalendarListViewController alloc] initWithNibName:@"CalendarListViewController" 
                                                                                      bundle:nil 
                                                                              andWithCurDate:root.prayerDate 
                                                                                andEventList:root.calEventsVC.eventsList 
                                                                              andPrayerTimes:root.prayerPeriodVC.pf.prayerTimes];*/
    //[Shared getEventsForDay:self.curDate];/*
    
    NSLog(@"Loading the Events table!");
    
    if (self.eventsTable==nil)
    {
        float dayListHeight = [Shared getScreenHeight]-295-44-20;
        
        NSLog(@"**** dayListHeight=%1.2f", dayListHeight);
    
        self.eventsTable= [[UITableView alloc] initWithFrame:CGRectMake(0, 295, 320, dayListHeight)
                                                                     style:UITableViewStylePlain];
    
        self.eventsTable.dataSource = self;
        self.eventsTable.delegate = self;
        [self.view addSubview:self.eventsTable];
        [self.bar bringSubviewToFront:self.eventsTable];
    }
    
    //todayEventsTableView.layer.cornerRadius = 5.0f;
    
    
    //[self.view sendSubviewToBack:self.eventsTable];
    //[self.view bringSubviewToFront:MainView];
    [self.view bringSubviewToFront:MainView];
   // self.view.backgroundColor = [UIColor colorWithPatternImage:[UIImage imageNamed:@"BottomBarBG"]];
    //self.monthScroller.view.backgroundColor = [UIColor colorWithPatternImage:[UIImage imageNamed:@"BottomBarBG"]];
    //MainView.backgroundColor = [UIColor colorWithPtternImage:[UIImage imageNamed:@"BottomBarBG"]];
    
    /*Mycal = [NSCalendar currentCalendar];
    //[currentDay retain];
    today = [NSDate date];
    weekdayComponents =[Mycal components:(NSMonthCalendarUnit | NSDayCalendarUnit | NSYearCalendarUnit | NSWeekdayCalendarUnit) fromDate:today];
    NSDate *FirstDateofMonth=[today dateByAddingTimeInterval:([weekdayComponents day]-1)*(-24*60*60)];
    weekdayComponents =[Mycal components:(NSMonthCalendarUnit | NSDayCalendarUnit | NSYearCalendarUnit | NSWeekdayCalendarUnit) fromDate:FirstDateofMonth];
    today = FirstDateofMonth;
    [today retain];
    cal = [NSCalendar currentCalendar];
    compA = [cal components:(NSMonthCalendarUnit | NSDayCalendarUnit | NSYearCalendarUnit | NSWeekdayCalendarUnit) fromDate:today];
    [compA setMonth:([compA month])];
    [self DrawMonth];
     */
    
    NSLog(@"Loading the day labels!");
    for (int i=0; i<7;i++)
    {
        UILabel *lbl = [[UILabel alloc] initWithFrame:CGRectMake(i * 46, 22, 46, 33)];
        lbl.text = [_dayNames objectAtIndex:i];
        lbl.backgroundColor = [UIColor clearColor];
        lbl.textColor = DAYLABEL_TEXT_COLOR;//[UIColor darkGrayColor];//[[UIColor alloc] initWithRed:0.90f green:0.80f blue:0.70f alpha:1.0f];
        lbl.font = [UIFont fontWithName:@"Helvetica-Bold" size:10.0f];//[UIFont boldSystemFontOfSize:13.0f];
        lbl.textAlignment = UITextAlignmentCenter;
        [self.imgView addSubview:lbl];
        [lbl release];
    }
   
    UIView *colorView = [[UIView alloc] initWithFrame:CGRectMake(0, 45, 320, 371)];
    colorView.userInteractionEnabled = NO;
    //colorView.backgroundColor = [[UIColor alloc] initWithRed:0.8 green:0.5 blue:0.2 alpha:0.35];
    //colorView.backgroundColor = [[UIColor alloc] initWithRed:0.9 green:0.65 blue:0.4 alpha:0.35];
    //colorView.backgroundColor = [[UIColor alloc] initWithRed:0.9 green:0.75 blue:0.5 alpha:0.35];
    colorView.backgroundColor = _colorOverlay;
    //colorView.backgroundColor = [[UIColor alloc] initWithRed:1.0f green:0.90f blue:0.80f alpha:0.30f];//[[UIColor alloc] initWithRed:0.3 green:0.15 blue:0.0 alpha:0.35];
    
    //colorView.backgroundColor = [[UIColor alloc] initWithRed:1.0f green:0.75f blue:0.50f alpha:0.30f];//[[UIColor alloc] 
    
    [self.view addSubview:colorView];

    [colorView release];
    
    NSLog(@"going to today!");
    
    [self goToToday:nil];
    
    NSLog(@"Calling draw today!");
    
    //[UIColor darkGrayColor];
    
    //self.view.backgroundColor = [[UIColor alloc] initWithRed:0.9 green:0.9 blue:0.9 alpha:1.0];//[UIColor darkGrayColor];
    
    NSLog(@"<-- end Loading Month view for month =%i", [self.curDate month]);
    
    //-(void)gotoDate:(NSDate *)dateTogoTo
    //[self gotoDate:self.curDate];
}

- (void)viewWillAppear:(BOOL)animated
{
    //
    [super viewWillAppear:animated];
    
    self.navigationController.navigationBarHidden = YES;
    
}

- (void)viewDidAppear:(BOOL)animated
{
    [super viewDidAppear:animated];
    
    self.navigationController.toolbarHidden = YES;
    
}

- (void)viewWillDisappear:(BOOL)animated
{
    [super viewWillDisappear:animated];
    self.navigationController.navigationBarHidden = NO;
    self.navigationController.toolbarHidden = NO;

}

- (void)viewDidDisappear:(BOOL)animated
{
    [super viewDidDisappear:animated];
}

-(void)refreshTable:(PrayerListDataSource *)controller
{
    [self.eventsTable reloadData];
}

#pragma mark - Table view data source

/*- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
    
    // Return the number of sections.
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    
    // Return the number of rows in the section.
    return [self.events count];
}
 */

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
    
    // Return the number of sections.
    return [self.eventListGroupByPrayerSource.prayerSections count];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    if (self.eventListGroupByPrayerSource.allEventsGrouped==nil)
    {
        return 1;
    }
    else 
    {
        NSArray *arr = [self.eventListGroupByPrayerSource.allEventsGrouped objectAtIndex:section];
        // Return the number of rows in the section.
        return (arr==nil || [arr count]==0)?1:[arr count];
    }
    
}

/*- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section
 {
 return [self.prayerSections objectAtIndex:section];
 }
 */


- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    NSArray *arr = [self.eventListGroupByPrayerSource.allEventsGrouped objectAtIndex:indexPath.section];
    
    if ([arr count]==0)
    {
        return 5.0f;
    }
    else
    {
        return 33.0f;
    }
    
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section
{
    return CELL_HEADER_HEIGHT;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section
{
    return [self.eventListGroupByPrayerSource getSectionViewForIndexSection:section];
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *CellIdentifier = @"Cell";
    
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    if (cell == nil) 
    {
        cell = [[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:CellIdentifier] autorelease];
    }
    
    NSArray *arr = [self.eventListGroupByPrayerSource.allEventsGrouped objectAtIndex:indexPath.section];
    
    
    
    if ([arr count]==0)
    {
        cell.textLabel.text = @"";
        cell.detailTextLabel.text = @"";
        cell.detailTextLabel.textAlignment = UITextAlignmentCenter;
        cell.detailTextLabel.font = [UIFont fontWithName:@"Helvetica-Oblique" size:8.0f];
        cell.detailTextLabel.textColor= [UIColor grayColor];
        cell.imageView.image = nil;
        cell.imageView.backgroundColor = [UIColor clearColor];
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
        cell.accessoryView = nil;
        //tableView.separatorColor= [UIColor clearColor];
    }
    else
    {
        EKEvent *curEvent = [arr objectAtIndex:indexPath.row];
        cell.textLabel.numberOfLines = 2;
        cell.selectionStyle = UITableViewCellSelectionStyleBlue;
        
        PrayerEvent *pe = [[PrayerEvent alloc] initWithString:curEvent.eventIdentifier];
        if (pe!=nil)
        {
            UIImage *img = [UIImage imageNamed:[NSString stringWithFormat:@"icon_0%i.png", pe.prayerIndex]];
            UIImageView *imgV = [[UIImageView alloc] initWithImage:img];
            cell.accessoryView = imgV;
            [imgV release];
        }
        else 
        {
            cell.accessoryView = nil;
        }
        
        if(curEvent.allDay)
        {
            cell.textLabel.text = @"All Day";
        }
        else
        {
            cell.textLabel.text = [NSString stringWithFormat:@"%@ - %@", [curEvent.startDate toString], [curEvent.endDate toString]];
        }
        cell.detailTextLabel.text = curEvent.title;
        cell.detailTextLabel.textColor = [UIColor darkGrayColor];
        cell.textLabel.textAlignment = UITextAlignmentRight;
        cell.detailTextLabel.font = [UIFont fontWithName:@"Helvetica-Oblique" size:12.0f];
        cell.textLabel.font = [UIFont fontWithName:@"Helvetica-Bold" size:16.0f];
        cell.textLabel.textColor= [UIColor blackColor];
        
        //EKCalendar *curCal = [self.cals objectAtIndex:indexPath.row];
        UIImage *img= [UIImage imageNamed:@"CalColor.png"];
        cell.imageView.image = img;
        cell.imageView.backgroundColor = [[UIColor alloc] initWithCGColor:curEvent.calendar.CGColor];
    }
    
    // Configure the cell...
    
    return cell;
}


/*- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *CellIdentifier = @"Cell";
    
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    if (cell == nil) {
        cell = [[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:CellIdentifier] autorelease];
    }
    
    EKEvent *_curEvent = [self.events objectAtIndex:indexPath.row];
    if (_curEvent.allDay)
    {
        cell.textLabel.text = @"all-day";
    }
    else 
    {
        cell.textLabel.text = [NSString stringWithFormat:@"%@ - %@", [_curEvent.startDate toString], [_curEvent.endDate toString]];
    }
    
    cell.detailTextLabel.text = _curEvent.title;
    
    UIImage *img= [UIImage imageNamed:@"CalColor.png"];
    cell.imageView.image = img;
    cell.imageView.backgroundColor = [[UIColor alloc] initWithCGColor:_curEvent.calendar.CGColor];

    
    // Configure the cell...
    
    return cell;
}

/*
 // Override to support conditional editing of the table view.
 - (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath
 {
 // Return NO if you do not want the specified item to be editable.
 return YES;
 }
 */

/*
 // Override to support editing the table view.
 - (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath
 {
 if (editingStyle == UITableViewCellEditingStyleDelete) {
 // Delete the row from the data source
 [tableView deleteRowsAtIndexPaths:[NSArray arrayWithObject:indexPath] withRowAnimation:UITableViewRowAnimationFade];
 }   
 else if (editingStyle == UITableViewCellEditingStyleInsert) {
 // Create a new instance of the appropriate class, insert it into the array, and add a new row to the table view
 }   
 }
 */

/*
 // Override to support rearranging the table view.
 - (void)tableView:(UITableView *)tableView moveRowAtIndexPath:(NSIndexPath *)fromIndexPath toIndexPath:(NSIndexPath *)toIndexPath
 {
 }
 */

/*
 // Override to support conditional rearranging of the table view.
 - (BOOL)tableView:(UITableView *)tableView canMoveRowAtIndexPath:(NSIndexPath *)indexPath
 {
 // Return NO if you do not want the item to be re-orderable.
 return YES;
 }
 */

#pragma mark - Table view delegate

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    // Navigation logic may go here. Create and push another view controller.
    /*
     <#DetailViewController#> *detailViewController = [[<#DetailViewController#> alloc] initWithNibName:@"<#Nib name#>" bundle:nil];
     // ...
     // Pass the selected object to the new view controller.
     [self.navigationController pushViewController:detailViewController animated:YES];
     [detailViewController release];
     */
    
    NSArray *arr = [self.eventListGroupByPrayerSource.allEventsGrouped objectAtIndex:indexPath.section];
    
    
    if ([arr count]>0)
    {
        EKEvent *curEvent = [arr objectAtIndex:indexPath.row];
        [self.delegate monthViewpickedEvent:self :curEvent];
        /*[self.delegate calendarEditEvent:self
                                        :curEvent];
        self._curSelectedEventIndexPath = indexPath;*/
        
        [tableView deselectRowAtIndexPath:indexPath animated:YES];
        
        //UITableViewCell *cell =  [tableView cellForRowAtIndexPath:indexPath];
        
    }

}

-(IBAction)invokeActionMenu:(id)sender
{
    [self.delegate monthViewInvokedActionMenu:self];
}

-(IBAction)goToToday:(id)sender
{
    Mycal = [NSCalendar currentCalendar];
    //[currentDay retain];
    today = [NSDate date];
    weekdayComponents =[Mycal components:(NSMonthCalendarUnit | NSDayCalendarUnit | NSYearCalendarUnit | NSWeekdayCalendarUnit) fromDate:today];
    NSDate *FirstDateofMonth=[today dateByAddingTimeInterval:([weekdayComponents day]-1)*(-24*60*60)];
    weekdayComponents =[Mycal components:(NSMonthCalendarUnit | NSDayCalendarUnit | NSYearCalendarUnit | NSWeekdayCalendarUnit) fromDate:FirstDateofMonth];
    today = FirstDateofMonth;
    [today retain];
    cal = [NSCalendar currentCalendar];
    compA = [cal components:(NSMonthCalendarUnit | NSDayCalendarUnit | NSYearCalendarUnit | NSWeekdayCalendarUnit) fromDate:today];
    [compA setMonth:([compA month])];
    
    
    [self.monthScroller scrollToCurrentMonth:YES];
    
    UIButton *btn =(UIButton *)[MainView viewWithTag:currentDay];
    [self BtnDayClicked:btn];
}

/*-(void)switchView:(id)sender
{
    
}
 */



//show previous month calendar when previous button press
-(IBAction)nextMonth:(id)sender
{
    [self navigateMonth:YES];
    [self.monthScroller navigateMonth:1];
}

//show next month calendar when next button press
-(IBAction)preMonth:(id)sender
{
    [self navigateMonth:NO];
    [self.monthScroller navigateMonth:0];
}

-(void)navigateMonth:(BOOL)nextMonth
{
    for (UIView *v in MainView.subviews)
    {
        if ([v isKindOfClass:[UIButton class]] && ![[v superview] isKindOfClass:[UIScrollView class]])
            [v removeFromSuperview];
    }
    cal = [NSCalendar currentCalendar];
    compA = [cal components:(NSMonthCalendarUnit | 
                             NSDayCalendarUnit | 
                             NSYearCalendarUnit | 
                             NSWeekdayCalendarUnit) fromDate:today];
    
    if (nextMonth)
    {
        [compA setMonth:([compA month]+1)];
    }
    else
    {
        [compA setMonth:([compA month]-1)];
    }
    
    [self DrawMonth];
}

-(void)updateNavigateBtnsCaption:(NSDate *)inCurDate
{
    //cal = [NSCalendar currentCalendar];
    //compA = [cal components:(NSMonthCalendarUnit | NSDayCalendarUnit | NSYearCalendarUnit | NSWeekdayCalendarUnit) fromDate:today];
    
    //[compA setMonth:([compA month]+1)];
    
    NSDate *_today = inCurDate;//[NSDate date];
    
    int curMonth = [_today month];
    int beforeMonth = curMonth==1?12:curMonth-1;
    int curYear = [_today year];
    int beforeYear = curMonth==1?curYear-1:curYear;
    int nextMonth = curMonth==12?1:curMonth + 1;
    int nextYear = curMonth==12?curYear+1:curYear;
    
    NSString* monthString = [_monthNames objectAtIndex:(nextMonth-1)];
    NSString *yearString = [NSString stringWithFormat:@" %d", nextYear];
    
    [btnNext setTitle: [monthString stringByAppendingString:yearString] forState:UIControlStateNormal];
    
    //cal = [NSCalendar currentCalendar];
    //compA = [cal components:(NSMonthCalendarUnit | NSDayCalendarUnit | NSYearCalendarUnit | NSWeekdayCalendarUnit) fromDate:today];
    
    //[compA setMonth:([compA month]-1)];
    
    monthString = [_monthNames objectAtIndex:(beforeMonth-1)];
    yearString = [NSString stringWithFormat:@" %d",beforeYear];
    
    [btnPre setTitle: [monthString stringByAppendingString:yearString] forState:UIControlStateNormal];
}

// return true value of current date, current month, current year
-(BOOL)isCurrentDate
{
    Mycal = [NSCalendar currentCalendar];
    currentHighlightDate = [NSDate date];
    currentHighLightDateComp = [Mycal components:(NSMonthCalendarUnit | NSDayCalendarUnit | NSYearCalendarUnit | NSWeekdayCalendarUnit) 
                                        fromDate:currentHighlightDate];
    currentDay = [currentHighLightDateComp day];
    currentMonth = [currentHighLightDateComp month];
    currentYear = [currentHighLightDateComp year];
    return YES;
}

-(int)getNumberOfDaysForAMonth:(int)month :(int)year
{
    NSCalendar *_cal = [NSCalendar currentCalendar];
    NSDateComponents *_comps = [[[NSDateComponents alloc] init] autorelease];
    
    // Set your month here
    [_comps setMonth:month];
    [_comps setYear:year];
    
    NSRange range = [_cal rangeOfUnit:NSDayCalendarUnit
                              inUnit:NSMonthCalendarUnit
                             forDate:[cal dateFromComponents:_comps]];
    return range.length;
}

-(NSArray *)getEventsForADay:(NSDate *)inDate
{
    NSPredicate *_anyPred = [NSPredicate predicateWithFormat:@"startDate>=%@ AND startDate<%@", [inDate dateAtStartOfDay], [inDate dateAtEndOfDay]];//[[_curNSDate addTimeInterval:D_DAY*1] dateAtStartOfDay]];
    NSArray *_retArray = [self.thisMonthEventList  filteredArrayUsingPredicate:_anyPred];
    return _retArray;
    //return _retArray;
}




//create calender when first time view load
-(void)DrawMonth
{
    flag = [self isCurrentDate];
    today = [cal dateFromComponents:compA];
    compB = [cal components:(NSMonthCalendarUnit | NSDayCalendarUnit | NSYearCalendarUnit | NSWeekdayCalendarUnit) fromDate:today];
    [today retain];
    NSInteger weekDay = [compB weekday];
    NSInteger month = [compB month];
    NSInteger year = [compB year];
    NSInteger DAY = [compB day];
    
    _month = month;
    _year = year;
    
    //NSLog(@"kapil");
    NSString* monthString = [_monthNames objectAtIndex:([compB month]-1)];
    NSString *yearString = [NSString stringWithFormat:@" %d",[compB year]];
    
    lblMonth.textAlignment =UITextAlignmentCenter; 
    lblMonth.text = [monthString stringByAppendingString:yearString];
    
    //self._topBar.topItem.title = [monthString stringByAppendingString:yearString];
    
    NSDate *_curDate = [cal dateFromComponents:compB];
    
    
    self.curDate = _curDate;
    NSLog(@"Drawing month %i", [self.curDate month]);
    
   // [self updateNavigateBtnsCaption :_curDate];
    
    int i,day;
    year = [yearString intValue];
    int x=(46*(weekDay-1)),y=0;
    int width=46,height=35;
    
    day = [self getNumberOfDaysForAMonth:month :year];
    
    MyDate *_startDate = [[MyDate alloc] initWithDay:1 andWithMonth:month andWithYear:year];
    MyDate *_endDate = [[MyDate alloc] initWithDay:day andWithMonth:month andWithYear:year];
    //NSMutableArray *_events = [self getEventsForAMonth:_startDate.curDate :_endDate.curDate];
    
    self.thisMonthEventList = [self getEventsForMonth:month :year];
    
    //for (x=1;x<36;x++)
    for(i=1;i<=day;i++)
    {
        UIImage *buttonImage = nil;
        
        UIButton *btn = [UIButton buttonWithType:UIButtonTypeCustom];//[[[UIButton alloc] init]WithFrame:CGRectMake(x,y,width,height)];
        btn.tag = i;
        btn.frame = CGRectMake(x,y,width,height);// = [UIButton buttonWithType:UIButtonTypeCustom];
        
        [btn addTarget:self 
                   action:@selector(BtnDayClicked:) 
         forControlEvents:UIControlEventTouchUpInside];
        
        //[btn setBackgroundImage:buttonImage forState:UIControlStateNormal];
        
        [btn setTitle:[NSString stringWithFormat:@"%d",i] forState:UIControlStateNormal];
        
        //MyDate *_curDate = [[MyDate alloc] initWithDay:i andWithMonth:month andWithYear:year];
        NSDate *_curNSDate = [Shared getNSDate:year:month:i];//_curDate.curDate;

        /*NSPredicate *_anyPred = [NSPredicate predicateWithFormat:@"startDate >=%@ AND startDate <%@", [_curNSDate dateAtStartOfDay], [[_curNSDate dateAtStartOfDay ] addTimeInterval:D_DAY*1]];*/
        //NSPredicate *_anyPred = [NSPredicate predicateWithFormat:@"startDate>=%@ AND startDate<%@", [_curNSDate dateAtStartOfDay], [_curNSDate dateAtEndOfDay]];//[[_curNSDate addTimeInterval:D_DAY*1] dateAtStartOfDay]];
        NSArray *_retArray = [self getEventsForADay:_curNSDate];//[_events filteredArrayUsingPredicate:_anyPred];
        
        BOOL hasEvents = [_retArray count]>0;
        
        if ((flag && (currentDay == i) && (currentMonth == month) && (currentYear == year))) //|| (i == 1 && (currentMonth != month))) 
        {
            if ([self.curDate day] == i && [self.curDate month]==month && [self.curDate year] == year)
            {
                buttonImage = [UIImage imageNamed:hasEvents?@"pickedTodayWithEventsGreen.png":@"pickedDayAndTodayGreen.png"];
            }
            else 
            {
                buttonImage = [UIImage imageNamed:hasEvents?@"todayWithEvents.png":@"todayEvent.png"];
            }
            
           // [btn setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
            //btn.titleLabel.shadowColor = [UIColor redColor];
            [btn.titleLabel setFont: [UIFont fontWithName:@"Helvetica-Bold" size:22.0f]];//[UIFont boldSystemFontOfSize:26.0f]];
            //[btn setBackgroundColor:[UIColor lightGrayColor]];
        }
        else
        {
            //buttonImage = [UIImage imageNamed:hasEvents?@"daysWithEvents.png":@"grey.png"];
            buttonImage = [UIImage imageNamed:hasEvents?@"OneDayWithEvents.png":@"oneDayBG.png"];
            //[btn setBackgroundImage:[UIImage imageNamed:@"red.png"] forState:UIControlStateHighlighted];
          //  [btn setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
            [btn.titleLabel setFont:[UIFont fontWithName:@"Helvetica-Bold" size:20.0f]];//[UIFont boldSystemFontOfSize:24.0f]];
            //[btn setTitleColor:[UIColor whiteColor] forState:UIControlStateHighlighted];
        }
        [btn setTitleColor:CAL_TXT forState:UIControlStateNormal];
        //[btn setTitleColor:CAL_TXT forState:UIControlStateNormal];
        //btn.layer.borderColor = BTN_BORDERCOLOR.CGColor;//[UIColor lightGrayColor].CGColor;
        //btn.layer.borderWidth = 0.75f;
        btn.backgroundColor = [Shared getBGDarkColor];//DAY_COLOR;
        [btn setBackgroundImage:buttonImage forState:UIControlStateNormal];
        
        [MainView addSubview:btn];
        //[btn release];
        if(x==276)
        {
            y+=height;
            x=0;
        }
        else
        {
            x+=width;
        }
    }
    self._preBtn = nil;
    UIButton *btn = nil;
    if ([[NSDate date] month] == [self.curDate month])
    {
        btn =(UIButton *)[MainView viewWithTag:currentDay];
    }
    else 
    {
        btn = (UIButton *)[MainView viewWithTag:1];
    }
    
    [self BtnDayClicked:btn];

    //self.thisMonthEventList = _events;
}

-(IBAction)pressDone:(id)sender
{
    //[self.delegate viewIsDismissed];
    [self dismissModalViewControllerAnimated:NO];
}

-(void)BtnDayClicked:(id)sender
{
    UIButton *btn=sender;
    if (self._preBtn!=nil && btn.tag==self._preBtn.tag) return;
    
    /*MyDate *pickedDate = [[MyDate alloc] initWithDay:btn.tag 
                                        andWithMonth:_month 
                                         andWithYear:_year];*/
    
    NSDate *pickedDate = [Shared getNSDate:_year :_month :btn.tag];
    BOOL bHasEvents = [[self getEventsForADay:pickedDate] count]>0;
    //self._prevBtnImg = [btn backgroundImageForState:UIControlStateNormal];
    
    BOOL bTodayIsPicked = [[pickedDate dateAtStartOfDay] isToday];
    
    if (!bTodayIsPicked)
    {
        [btn setBackgroundImage:[UIImage imageNamed:bHasEvents?@"pickedDayWithEventsGreen.png":@"pickedDayEventGreen.png"] forState:UIControlStateNormal];
    }
    else 
    {
        [btn setBackgroundImage:[UIImage imageNamed:bHasEvents?@"pickedTodayWithEventsGreen.png":@"pickedDayAndTodayGreen.png"] forState:UIControlStateNormal];
    }
    
    /*MyDate *prevBtnDate = [[MyDate alloc] initWithDay:_preBtn.tag 
                                       andWithMonth:_month 
                                        andWithYear:_year];
     */

    if (self._preBtn!=nil)
    {
        NSDate *_prevPickedDate = [[Shared getNSDate:_year :_month :_preBtn.tag] dateAtStartOfDay];
        BOOL bPrevBtnIsToday = [[_prevPickedDate dateAtStartOfDay] isToday];
        
        BOOL bHasEvents = [[self getEventsForADay:_prevPickedDate] count]>0;
        
        if (!bPrevBtnIsToday)
        {
           // [self._preBtn setBackgroundImage:[UIImage imageNamed:bHasEvents?@"daysWithEvents.png":@"grey.png"] forState:UIControlStateNormal];
            [self._preBtn setBackgroundImage:[UIImage imageNamed:bHasEvents?@"OneDayWithEvents.png":@"oneDayBG.png"] forState:UIControlStateNormal];
        }
        else 
        {
            [self._preBtn setBackgroundImage:[UIImage imageNamed:bHasEvents?@"todayWithEvents.png":@"todayEvent.png"] forState:UIControlStateNormal];
        }
        
    }
    
    //btn.backgroundColor = [[UIColor alloc] initWithRed:0.9 green:0.7 blue:0.6 alpha:0.5];
    
    
    
    //[self.delegate dayPicked:pickedDate.curDate];
    
    //self.events =  [CalendarPeriodsViewController getEventsForADay:pickedDate.curDate];
    //[self.eventsTable reloadData];
    
    //[self.eventListGroupByPrayerSource updateList:pickedDate];
    
    [self refreshEvents:pickedDate];
    
    self._preBtn = btn;
    
    self.curDate = pickedDate;
    [Shared setActiveDate:self.curDate];
    //[self.delegate viewIsDismissed];
    //[self dismissModalViewControllerAnimated:NO];
    //[ setTextColor:[UIColor blackColor]];
    //[btnDay setSelected:NO];
}

-(void)pickADateFromStrip:(NSDate *)pickedDate
{
    if ([pickedDate month] == [self.curDate month] && [pickedDate year] == [self.curDate year]) 
        return;
    [self gotoDate:pickedDate];
    /*
    for (UIView *v in MainView.subviews)
    {
        if ([v isKindOfClass:[UIButton class]])
            [v removeFromSuperview];
    }
    
    cal = [NSCalendar currentCalendar];
    compA = [cal components:(NSMonthCalendarUnit | NSDayCalendarUnit | NSYearCalendarUnit | NSWeekdayCalendarUnit) fromDate:pickedDate];
    
    [self DrawMonth];
    
    BOOL bCurrentMonth = ([[NSDate date] month] == _month && [[NSDate date] year]==_year);
    
    if (!bCurrentMonth)
    {
        UIButton *btn = (UIButton *)[MainView viewWithTag:1];
        [self BtnDayClicked:btn];
    }
     */
}

-(void)gotoDate:(NSDate *)dateTogoTo
{
    for (UIView *v in MainView.subviews)
    {
        if ([v isKindOfClass:[UIButton class]])
            [v removeFromSuperview];
    }
    
    cal = [NSCalendar currentCalendar];
    compA = [cal components:(NSMonthCalendarUnit | NSDayCalendarUnit | NSYearCalendarUnit | NSWeekdayCalendarUnit) fromDate:dateTogoTo];
    
    [self DrawMonth];
    
    BOOL bCurrentMonth = ([[NSDate date] month] == _month && [[NSDate date] year]==_year);
    
    if (!bCurrentMonth)
    {
        UIButton *btn = (UIButton *)[MainView viewWithTag:1];
        [self BtnDayClicked:btn];
    }
}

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
