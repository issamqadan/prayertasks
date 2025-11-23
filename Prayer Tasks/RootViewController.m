//
//  RootViewController.m
//  Prayer Tasks
//
//  Created by Issam S Qadan on 9/18/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//
//#import "PrayTime.h"
#import "RootViewController.h"
#import "PrayerTimeViewController.h"

#import "Calculation.h"
#import "CalculationMethod.h"
#import "MyTime.h"
#import "MyDate.h"
#import "Location.h"
#import "PrayerEvent.h"
#import "HelpAboutViewController.h"

#import "PrayerTimePointer.h"

#import "DayViewHourCell.h"

@interface RootViewController ()
- (void)configureCell:(DayViewHourCell *)cell atIndexPath:(NSIndexPath *)indexPath;
-(void)loadNewPrayerEvent:(int )prayerToPick;
-(NSMutableArray *)updateEventListWithCalculations:(NSMutableArray *)eventList;
@end

@implementation RootViewController


static int TAG_MASKVIEW = 9821;
static int TAG_DATEPICKER = 101;
static int TAG_DATEPICKERVIEW = 8127;
static int TAG_NEWEVENTVIEW = 1233241;
static int TAG_MASKVIEW_TODAYMENU=9822;
static int TAG_LOCKEDVIEW=72346;

static int TAG_ACTIONSHEET_EVENT_ONEDAY=100020;
static int TAG_ACTIONSHEET_EVENT_REPEATABLE=100021;

@synthesize _initialLoad;// = ____initialLoad;
@synthesize fetchedResultsController = __fetchedResultsController;
@synthesize managedObjectContext = __managedObjectContext;
@synthesize bCalendarSelectionChanged = __bCalendarSelectionChanged;

@synthesize _editEvent, _calView, _syncEventDuration, _progressWatcher, _synctotalUpdates,_syncCurrentUpdate, _syncEventStore, _sycnEventList, _syncEvent, _syncPrayerIndex, _syncMinutesBeforeOrAfterPrayer, _synBeforeOrAfter, calEventsVC, dview, waitor, imgName, prayerDate, pf, prayerTimesHourByHour, prayerColors, curPrayerColor, prevPrayerColor, prayerPeriodVC, calTableView, curSavedSettings, pageNextNagigationRecognizer, pagePrevNagigationRecognizer, DataNavigator, detailViewController, curDayTime, _activeMonthView, _activeCalendarListVC, _syncAddPrayerEventViewController, _curEditEventTitle, _curEditEventLocation, _curEditEventNote;
//@synthesize locationManager, cityName;
//@synthesize calView, calViewBar;

- (void)viewDidUnload
{
    [super viewDidUnload];
    
    // Relinquish ownership of anything that can be recreated in viewDidLoad or on demand.
    // For example: self.myOutlet = nil;
}

- (void)dealloc
{
    [__fetchedResultsController release];
    [__managedObjectContext release];
    

    [_editEvent release];
    [_curEditEventTitle release];
    [_curEditEventLocation release];
    [_curEditEventNote release];
    
    [_syncAddPrayerEventViewController release];
    
    [_activeCalendarListVC release];
    
    [_activeMonthView release];
    
    
    [_progressWatcher release];
    [_syncEvent release];
     
    [_syncEventStore release];
    
    
    [_sycnEventList release];
    
    [curSavedSettings release];
    
    [detailViewController release];
    
    [DataNavigator release];
    
    [pageNextNagigationRecognizer release];
    [pagePrevNagigationRecognizer release];
    
    [waitor release];
    
    [calEventsVC release];
    
    [imgName release];
    
    [calTableView release];
    // IBOutlet UIView *rootView release];
    
    [prayerDate release];
    [curDayTime release];
    
    [pf release];
    [prayerTimesHourByHour release];
    [prayerColors release];
    
    [curPrayerColor release];
    [prevPrayerColor release];
    
    [prayerPeriodVC release];
    
    [_calView release];
    
    [super dealloc];
}

- (void)viewDidLoad
{
    [super viewDidLoad];
    
    _curPrayerIndex = 0;
    __bCalendarSelectionChanged = NO;
    //self.curSavedSettings = [Shared getSettings];//[[SavedSettings alloc] init];
    
    //[self.curSavedSettings loadSettings];
    
    //if (self.curSavedSettings._cityName==nil)
    //{
    //    self.curSavedSettings = nil;
    //}
    self.curSavedSettings = [Shared getSettings];
    NSLog(@"Loaded saved settings %@", [self.curSavedSettings toString]);
    
   // UIImageView *topBGView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"TopBarBG.png"]];
    /*self.navigationController.toolbar.backgroundColor = [UIColor colorWithPatternImage:[UIImage imageNamed:@"BottomBarBG.png"]]; [[UIColor alloc] initWithRed:0.15 
                                                                          green:0.15 
                                                                           blue:0.15
                                                                          alpha:1.0];*/
    
    /*self.navigationController.navigationBar.backgroundColor = [UIColor colorWithPatternImage:[UIImage imageNamed:@"TopBarBG.png"]]; [[UIColor alloc] initWithRed:0.10
                                                                               green:0.05
                                                                                blue:0.025 
                                                                               alpha:1.0];*/
    
    /*for (UISwipeGestureRecognizer *curGR in [self.view gestureRecognizers])
    {
        [self.view removeGestureRecognizer: curGR];
    }
    */

   // [self.navigationController.navigationBar setBackgroundImage:[UIImage imageNamed:@"TopBarBG.png"] forBarMetrics:UIBarMetricsDefault];
    
    //[self.navigationController.toolbar setBackgroundImage:[UIImage imageNamed:@"BottomBarBG.png"] forToolbarPosition:UIToolbarPositionBottom barMetrics:UIBarMetricsDefault];   
    [[UIApplication sharedApplication] setStatusBarStyle:UIStatusBarStyleBlackTranslucent animated:YES];
   // [self.navigationController.navigationBar setBackgroundImage:[UIImage imageNamed:@"topbar.png"] forBarMetrics:UIBarMetricsDefault];
    self.navigationController.delegate = self;
    self.navigationController.toolbar.tintColor = [Shared getBottobBarColor];//self.navigationController.navigationBar.tintColor;
    //self.navigationController.navigationBar.tintColor = [UIColor darkGrayColor];
    Shared.commonColor = self.navigationController.navigationBar.tintColor;
    //[Shared setCommonColor:self.navigationController.navigationBar.tintColor];
    
    if (self.pageNextNagigationRecognizer==nil && [self.calTableView gestureRecognizers].count==TV_INI_GESTURES_COUNT)
	{
		UISwipeGestureRecognizer *nrecognizer = [[UISwipeGestureRecognizer alloc] initWithTarget:self action:@selector(moveToTheNextDaySwipe)];
		//UISwipeGestureRecognizerDirectionRight | UISwipeGestureRecognizerDirectionDown |  UISwipeGestureRecognizerDirectionUp
		[nrecognizer setDirection:(UISwipeGestureRecognizerDirectionLeft)];
		[self.calTableView addGestureRecognizer:nrecognizer];
		//self.flashCardRecognizer = recognizer;
		self.pageNextNagigationRecognizer = nrecognizer;
		[nrecognizer release];
	}
    
    NSLog(@"CalTableView getstureRecognizers count = %i", [self.calTableView gestureRecognizers].count);
	
	if (self.pagePrevNagigationRecognizer==nil && [self.calTableView gestureRecognizers].count==TV_INI_GESTURES_COUNT + 1)
	{
		UISwipeGestureRecognizer *precognizer = [[UISwipeGestureRecognizer alloc] initWithTarget:self action:@selector(moveToPreviousSwipe)];
		//UISwipeGestureRecognizerDirectionRight | UISwipeGestureRecognizerDirectionDown |  UISwipeGestureRecognizerDirectionUp
		[precognizer setDirection:(UISwipeGestureRecognizerDirectionRight)];
		[self.calTableView addGestureRecognizer:precognizer];
		//self.flashCardRecognizer = precognizer;
		self.pagePrevNagigationRecognizer = precognizer;
		[precognizer release];
	}
    
    self._initialLoad = YES;
    self.imgName = @"DayViewHourNew.png";//@"DayViewHour1.png";
    self.view.frame = CGRectMake(0, 0, 320, 460);
    //self.view.backgroundColor = [UIColor yellowColor];
    //self.calTableView.frame = CGRectMake(0, 50, 320, 410);
    [self addRemoveDateNav:YES];
    
    // Set up the edit and add buttons.
    //-(void)deleteEvent:(id)sender

    UIButton *showCalendarList = [[UIButton alloc] initWithFrame:CGRectMake(0, 0, 180, 36)];
    showCalendarList.tag=43321;

    showCalendarList.titleLabel.font = [UIFont fontWithName:@"Helvetica-Bold" size:18.0f];
    showCalendarList.titleLabel.shadowColor = [UIColor lightGrayColor];
    
    showCalendarList.backgroundColor = [[UIColor alloc] initWithRed:0.50 green:0.25 blue:0.0 alpha:0.05f];
    showCalendarList.layer.borderColor = [UIColor blackColor].CGColor;
    showCalendarList.layer.borderWidth = 1.0f;
    
    
    //showCalendarList = [UIButton buttonWithType:UIButtonTypeCustom];
    
    //[Shared getEventStore];
    
    /*NSArray *cals = [[Shared getSettings] getCalendars];
    
    int _calCount;
    
    if (cals==nil)
    {
        _calCount = [[Shared getCaledandar] count];
    }
    else
    {
        if ([cals count]>0)
        {
            if ([cals count]==1)
            {
                if ([[cals objectAtIndex:0] length]<2)
                {
                    _calCount=0;
                }
                else
                {
                    _calCount = [cals count];
                }
            }
            
        }
        else
        {
            _calCount=0;
        }
    }*/
        /*
    UIImage *buttonImage = [UIImage imageNamed:@"btnSettings.png"];
    UIButton *aButton = [UIButton buttonWithType:UIButtonTypeCustom];
    [aButton setImage:buttonImage forState:UIControlStateNormal];
    aButton.frame = CGRectMake(0.0, 0.0, buttonImage.size.width, buttonImage.size.height);
    UIBarButtonItem *aBarButtonItem = [[UIBarButtonItem alloc] initWithCustomView:aButton];
    
    [aButton addTarget:self action:@selector(loadSettingView) forControlEvents:UIControlEventTouchUpInside];*/
    
    UIBarButtonItem *btnSettings = [[UIBarButtonItem alloc] initWithTitle:@""
                                                               style:UIBarButtonItemStyleBordered 
                                                              target:self
                                                              action:@selector(loadSettingView)];
    btnSettings.image = [UIImage imageNamed:@"btnSettings.png"];
    //[[UIBarButtonItem alloc] initWithTitle:@"" style:UIBarButtonItemStylePlain target:self action:@selector(loadSettingView)];//[[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemEdit target:self action:@selector(showCal:)];//self.editButtonItem;
    self.navigationItem.rightBarButtonItem = btnSettings;
    [btnSettings release];
    
    UIImage *btnImg = [UIImage imageNamed:@"addPrayerTasks1.png"];
    //UIButton *aBtn = [UIButton buttonWithType:UIButtonTypeCustom];//[[UIButton alloc] initWithFrame:CGRectMake(0, 0, btnImg.size.width/2, btnImg.size.width/2)];
    //[aBtn setImage:btnImg forState:UIControlStateNormal];
    //[aBtn addTarget:self action:@selector(AddPrayer:) forControlEvents:UIControlStateNormal];
   // aBtn.frame = CGRectMake(0, 0, btnImg.size.width, btnImg.size.height) ;
    //UIBarButtonItem *addPrayerEvent = [[UIBarButtonItem alloc] initWithCustomView:aBtn];
    //addPrayerEvent.style = UIBarButtonItemStyleBordered;
    /*UIBarButtonItem *addPrayerEvent = [[UIBarButtonItem alloc] initWithImage:btnImg
                                                                       style:UIBarButtonItemStyleBordered 
                                                                      target:self 
                                                                      action:@selector(AddPrayer:)];*/
    
    /*UIBarButtonItem *addPrayerEvent = [[UIBarButtonItem alloc] initWithTitle:@"Add Prayer Event" 
                                                                       style:UIBarButtonItemStyleBordered 
                                                                      target:self 
                                                                      action:@selector(AddPrayer:)];*/
    
    
    UIBarButtonItem *addButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemAdd 
                                                                               target:self 
                                                                               action:@selector(showNewEventMenu)];
    

    
    addButton.style = UIBarButtonItemStylePlain;
    self.navigationItem.leftBarButtonItem = addButton;
    [addButton release];
    
    //self.navigationItem.rightBarButtonItems = [[NSArray alloc] initWithObjects:addButton, addPrayerEvent, nil];
    //[addButton release];
    
    /*UISegmentedControl *addEvents = [[UISegmentedControl alloc] initWithItems:
                                   [NSArray arrayWithObjects: @"", @"", nil]];
    //addEvents.frame = CGRectMake(0, 0, 80, 30);
    addEvents.segmentedControlStyle = UISegmentedControlStyleBar;
    
    [addEvents setWidth:50 forSegmentAtIndex:0];
    [addEvents setWidth:30 forSegmentAtIndex:1];
    
    [addEvents setImage:btnImg forSegmentAtIndex:0];
    [addEvents setImage:[UIImage imageNamed:@"AddEvents.png"] forSegmentAtIndex:1];
    
    UIBarButtonItem *btnN = [[UIBarButtonItem alloc] initWithCustomView:addEvents];
    [addEvents setMomentary:YES];
    
    //-(void)showNewEventMenu
    
    [addEvents addTarget:self action:@selector(showNewEventMenu) forControlEvents:UIControlEventValueChanged];
    self.navigationItem.rightBarButtonItem = (UINavigationItem *)btnN;*/
    
    
    
    UISegmentedControl *calView = [[UISegmentedControl alloc] initWithItems:
                                   [NSArray arrayWithObjects: @"List" ,@"Day", @"Month", nil]];
    [calView setSegmentedControlStyle:UISegmentedControlStyleBezeled];
    
    [calView setImage:[UIImage imageNamed:@"calviewIconList.png"] forSegmentAtIndex:0];
    [calView setImage:[UIImage imageNamed:@"calviewIconDay.png"] forSegmentAtIndex:1];
    [calView setImage:[UIImage imageNamed:@"calviewIconMonth.png"] forSegmentAtIndex:2];
    
    calView.segmentedControlStyle = UISegmentedControlStyleBar;
    calView.frame = CGRectMake(0, 0, 135, calView.frame.size.height);
    
    [calView setWidth:45.0f forSegmentAtIndex:0];
    [calView setWidth:45.0f forSegmentAtIndex:1];
    [calView setWidth:45.0f forSegmentAtIndex:2];

    
    calView.selectedSegmentIndex = 1;
    _prevSelected = calView.selectedSegmentIndex;
    calView.tintColor = [Shared getViewSwitcherColor
                         ];//self.navigationController.toolbar.tintColor;
    
    self.prayerColors = [[NSMutableArray alloc] initWithObjects:[UIColor greenColor], [UIColor brownColor], [UIColor blueColor], [UIColor orangeColor], [UIColor yellowColor], [UIColor grayColor], nil];

    
    UIBarButtonItem *calViewBtn = [[UIBarButtonItem alloc] initWithCustomView:calView];
    UIBarButtonItem *space1 = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemFlexibleSpace target:self action:nil];
    [space1 setWidth:50.0f];
    UIBarButtonItem *btnToday = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemAction target:self action:@selector(showGotoMenu:)];//[[UIBarButtonItem alloc] initWithTitle:@"Today" style:UIBarButtonItemStyleBordered target:self action:@selector(GoToToday:)];

    //UIButton *todayBtn =  [[UIButton alloc] initWithFrame:CGRectMake(0, 0, 60, 31)];
    //todayBtn.backgroundColor = [Shared getBottobBarColor];//[UIColor clearColor];
    //todayBtn.layer.cornerRadius=5.0f;
    //todayBtn.layer.borderColor = [Shared getBottobBarColor].CGColor;
    //todayBtn.layer.borderWidth = 1.25f;
    //todayBtn.tag = 5050;

    //[todayBtn addTarget:self action:@selector(pickToday:) forControlEvents:UIControlEventTouchDown];
    //[todayBtn addTarget:self action:@selector(showGotoMenu:) forControlEvents:UIControlEventTouchDown];
    //[todayBtn addTarget:self action:@selector(startWaiting:) forControlEvents:UIControlEventTouchDown];
    //[todayBtn addTarget:self action:@selector(endWaiting:) forControlEvents:UIControlEventTouchUpInside];
    
    
    //SavedSettings *settings = [Shared getSettings];
    
    //NSString *str = settings._showTodayOrGoto<=1?@"btnToday.png":@"btnGoto.png";
    //[todayBtn setTitle:str forState:UIControlStateNormal];
    //[todayBtn setBackgroundImage:[UIImage imageNamed:str] forState:UIControlStateNormal];
    //UIView *todayBtnView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 60, 31)];
    //todayBtnView.backgroundColor = [Shared getBottobBarColor];//[UIColor clearColor];
    //todayBtnView.layer.cornerRadius=5.0f;
    //todayBtnView.layer.borderWidth=1.25f;
    //todayBtnView.layer.borderColor=[Shared getBottobBarColor].CGColor;
    
    //[Shared addGradientToolBar:todayBtn];
    //[todayBtnView addSubview:todayBtn];
    
    //UIBarButtonItem *btnToday = [[UIBarButtonItem alloc] initWithCustomView:todayBtnView];
    //[todayBtn release];
    
    btnToday.style = UIBarButtonItemStyleBordered;
    btnToday.tintColor = [Shared getViewSwitcherColor];
    //btnToday.tintColor = [UIColor darkGrayColor];
    
    [calView addTarget:self action:@selector(switchView:) forControlEvents:UIControlEventValueChanged];
    self._calView = calView;
    [calView release];
    
    UIBarButtonItem *btnCurrentPrayers = [[UIBarButtonItem alloc] initWithTitle:@"Prayer" style:UIBarButtonItemStyleBordered target:self action:@selector(showPrayerView)];
    //[[UIBarButtonItem alloc] initWithImage:[UIImage imageNamed:@"prayerIcon.png"] style:UIBarButtonItemStyleBordered target:self action:@selector(showPrayerView)];
    /*[[UIBarButtonItem alloc] initWithImage:[UIImage imageNamed:@"prayerIcon.png"] 
style:UIBarButtonItemStyleBordered 
target:self 
action:@selector(showPrayerView)];*/
     
    //[[UIBarButtonItem alloc] initWithTitle:@"" style:UIBarButtonItemStyleBordered target:self action:@selector(showPrayerView)];
    //btnCurrentPrayers.image =[UIImage imageNamed:@"prayerIcon.png"];
                              
    //btnCurrentPrayers.tintColor = [UIColor darkGrayColor];
    //btnCurrentPrayers.title = @"Prayer";
    btnCurrentPrayers.tintColor = [Shared getViewSwitcherColor];
    NSArray *barArray = [NSArray arrayWithObjects: btnToday, space1, calViewBtn, space1, btnCurrentPrayers, nil];
    [self setToolbarItems:barArray animated:YES];
    
    self.calTableView.rowHeight = 60.0f;
    self.calTableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    
    // Get the time
   // [self scrollToCurrentHour];
    self.calTableView.backgroundColor =  [[UIColor alloc] initWithRed:0.95 
                                                             green:0.95 
                                                              blue:0.95 
                                                             alpha:1.0];
   
    if ([Shared isSplashMode]) return;
    _prayerIndex = 0;
    
    //if (self.curSavedSettings==nil)
    //{
       
    WaitingViewController *_waiting = [[WaitingViewController alloc] initWithContainor:self.navigationController.view.superview];
    _waiting.view.frame = CGRectMake((self.view.frame.size.width - _waiting.view.frame.size.width)/2, 220, _waiting.view.frame.size.width, _waiting.view.frame.size.height);
    _waiting.delegate = self;
    
    [_waiting start];
    
    [_waiting release];
   // [_lbl release];
    //}
    
    self.prayerDate = [NSDate date];
    
    self.prayerPeriodVC = [[PrayerPeriodsViewController alloc] initWithNibName:@"PrayerPeriodsViewController" bundle:nil withPrayerDate:self.prayerDate];
    
    //_prayerPeriodVC = [[PrayerPeriodsViewController alloc] initWithNibName:@"PrayerPeriodsViewController" bundle:nil withPrayerDate:[NSDate date]];
    
    self.prayerPeriodVC.delegate = self;
    self.prayerPeriodVC.activeSavedSettings = self.curSavedSettings;
    //self.prayerPeriodVC.prayerDate = [NSDate date];
    self.prayerPeriodVC.view.backgroundColor = [[UIColor alloc] initWithRed:0.9 
                                                                 green:0.9
                                                                  blue:0.9
                                                                 alpha:0.00];
    self.prayerPeriodVC.view.frame = CGRectMake(54, 0, 35, 1440);
    //self.prayerPeriodVC.view.layer.cornerRadius = 2.5f;
    //self.prayerPeriodVC.view.layer.borderColor = [[UIColor lightGrayColor] CGColor];
    //self.prayerPeriodVC.view.layer.borderWidth = 1.0f;
    self.prayerPeriodVC.fScale = 1.0;
    self.prayerPeriodVC.fWidth = 35;
    self.prayerPeriodVC.fxLocation = 1;
    self.prayerPeriodVC.fyLocation = 42;
    
    [self.prayerPeriodVC go]; // start locating and then calculating
    //self.prayerPeriodVC = _prayerPeriodVC;
    
    //[_prayerPeriodVC release];
    
    //if ([Shared grantedAccessToCalendar])
    //{
        self.calEventsVC = [[CalendarPeriodsViewController alloc] initWithNibName:@"CalendarPeriodsViewController" bundle:nil];
        self.calEventsVC.eventStore = [Shared getEventStore];
        self.calEventsVC.delegate = self;
        self.calEventsVC .view.frame = CGRectMake(90, 0, 220, 1540 + self.calTableView.tableFooterView.frame.size.height + self.calTableView.tableHeaderView.frame.size.height);
        self.calEventsVC .view.backgroundColor = [UIColor clearColor];/*[[UIColor alloc] initWithRed:0.5
                                                                       green:0.1
                                                                       blue:0.15
                                                                       alpha:0.50];*/
        self.calEventsVC.curDate = self.prayerDate;
        [self.calEventsVC  _addEventsBlocks];
        [self.calTableView addSubview:self.calEventsVC .view];
    
    
    if ([Shared isIOS6] && ![Shared grantedAccessToCalendar] && !self.curSavedSettings.bAlreadyShowWarningAboutGrantingAccessToCalendar)
    {
        [self showNoAccessToCalendarView];
    }
    
    BOOL bGrantedAccessToCal = [Shared grantedAccessToCalendar];
    SEL ShowCalSEL = bGrantedAccessToCal?@selector(showCal:):@selector(showNoAccessToCalendarView) ;
    
    //_calCount = [[[Shared getSettings] getCalendars] count];
    [showCalendarList addTarget:self action:ShowCalSEL forControlEvents:UIControlEventTouchUpInside];
    
    UIView *titleView = [[UIView alloc] initWithFrame:showCalendarList.frame];
    [titleView addSubview:showCalendarList];
    self.navigationItem.titleView = titleView;
    [titleView release];
    [showCalendarList release];

    //}
   // [evensView release];
    
   /* [[NSNotificationCenter defaultCenter] addObserver:self 
                                             selector:@selector(storeChanged:) 
                                                 name:EKEventStoreChangedNotification 
                                               object:self.calEventsVC.eventStore];*/
    
    //[self performSelector:@selector(scrollToCurrentHour) withObject:nil afterDelay:2.0];

   // [self removeEventChangeNotificationObserver];
   // [self addEventChangeNotificationObserver];
    [self scrollToCurrentHour];
    //[self insertTimePointer];
    
    
    /*self.prayerPeriodVC.whereToInsertTheIndicator = CGRectMake(0, 
       
     self.tableView.indexPathForSelectedRow.row * 60, 0, 0); */
}


//[todayBtn addTarget:self action:@selector(pickToday:) forControlEvents:UIControlEventTouchDown];
//[todayBtn addTarget:self action:@selector(showGotoMenu:) forControlEvents:UIControlEventTouchDown];
-(void)startWaiting:(id)sender
{
    UIButton *btn =sender;
    [btn removeTarget:self action:@selector(pickToday:) forControlEvents:UIControlEventTouchUpInside];
    
    [self performSelector:@selector(shortWaiting:) withObject:sender afterDelay:0.1f];
    [self performSelector:@selector(longWaiting:) withObject:sender afterDelay:0.5f];
    //self.waiter = [NSTimer timerWithTimeInterval:1.0f target:self selector:@selector(doneWaiting) userInfo:nil repeats:NO];//[[NSTimer alloc] initWithFireDate:nil interval:1.0f target:self selector:@selector(doneWaiting:) userInfo:nil repeats:NO];
    
}

-(void)longWaiting:(id)sender
{
    //UIButton *btn = sender;
    //[NSObject cancelPreviousPerformRequestsWithTarget:self selector:@selector(endWaiting:) object:btn];
    //[NSObject cancelPreviousPerformRequestsWithTarget:self selector:@selector(longWaiting:) object:sender];
    UIButton *btn = sender;
    [[btn.layer.sublayers objectAtIndex:1] removeFromSuperlayer];
    [btn removeTarget:self action:@selector(pickToday:) forControlEvents:UIControlEventTouchUpInside];
    [self showGotoMenu:nil];
}

-(void)shortWaiting:(id)sender
{
    UIButton *btn = sender;
    [btn addTarget:self action:@selector(pickedTodayOption:) forControlEvents:UIControlEventTouchUpInside];
    
    //[self pickToday:nil];
    
}

-(void)pickedTodayOption:(id)sender
{
    [NSObject cancelPreviousPerformRequestsWithTarget:self selector:@selector(longWaiting:) object:sender];
    [self pickToday:nil];
}

-(void)updateCalendarCountCaption
{
    UIButton *btn = (UIButton *)[self.navigationItem.titleView viewWithTag:43321];
    btn.layer.borderWidth = 1.0f;
    
    btn.backgroundColor = [[UIColor alloc] initWithRed:0.50 green:0.25 blue:0.0 alpha:0.05f];
    
    //showCalendarList = [UIButton buttonWithType:UIButtonTypeCustom];
    NSArray *cals = [[Shared getSettings] getCalendars];
    NSArray *storeCals = [[Shared getEventStore] calendars];
    
    int _calCount =cals==nil?-1:[cals count];
    NSString *calCountCaption=(_calCount==-1 || [storeCals count]==[cals count])?@"All Calendars":[NSString stringWithFormat:@"%i Calendars", _calCount ];
    NSString *calBtnCaption = [Shared grantedAccessToCalendar]?calCountCaption :@"Not Granted";
    [btn setTitle:calBtnCaption forState:UIControlStateNormal];
}

-(IBAction)showCalendarList:(id)sender
{
    [self showCal:sender];
}

-(void)viewDidAppear:(BOOL)animated
{
    [self addEventChangeNotificationObserver];
    //[self showHideToolbar:NO];
    
    //[self addRemoveDateNav:YES];    
}


- (void)viewWillAppear:(BOOL)animated
{
    self.title = @"";
    [super viewWillAppear:animated];
}

/*
 - (void)viewDidAppear:(BOOL)animated
 {
 [super viewDidAppear:animated];
 }
 */

- (void)viewWillDisappear:(BOOL)animated
{
    //self.title = @"Back";
	[super viewWillDisappear:animated];
}

- (void)viewDidDisappear:(BOOL)animated
{
    [self removeEventChangeNotificationObserver];
	[super viewDidDisappear:animated];
}


-(void)addEventChangeNotificationObserver
{
    [[NSNotificationCenter defaultCenter] addObserver:self 
                                             selector:@selector(storeChanged:) 
                                                 name:EKEventStoreChangedNotification 
                                               object:self.calEventsVC.eventStore];
}

-(void)removeEventChangeNotificationObserver
{
    // no longer wanting to listen for download completion
    [[NSNotificationCenter defaultCenter] removeObserver:self
                                                    name:EKEventStoreChangedNotification
                                                  object:self.calEventsVC.eventStore];

}

-(void)showHideToolbar:(BOOL)state
{
    CGRect _rect = self.calTableView.frame;
    
    NSLog(@"calTableView height = %i", (int)_rect.size.height);
    
    if (state)
    {    
        self.calTableView.frame = CGRectMake(_rect.origin.x, 
                                         _rect.origin.y, 
                                         _rect.size.width, 
                                         366);
    }
    else
    {
        self.calTableView.frame = CGRectMake(_rect.origin.x, 
                                             _rect.origin.y, 
                                             _rect.size.width, 
                                            322);
    }
    
    [self insertTimePointer];
    
    [UIView beginAnimations:@"ShowPrayer" context:nil];
    [UIView setAnimationDuration:0.5];
    
    if (state)
    {
        self.navigationController.toolbar.frame = CGRectMake(0, 480, 320, 44);
    }
    else
    {
        self.navigationController.toolbar.frame = CGRectMake(0, 436, 320, 44);
    }
    
    
    
    [UIView setAnimationCurve:UIViewAnimationCurveEaseOut];
    [UIView commitAnimations];

}

-(void)showPrayerView
{
    //[self showHideToolbar:YES];
    //[self dismissMenuFromAll];
    [self loadPrayerView];
    //[self performSelector:@selector(loadPrayerView) withObject:nil afterDelay:0.5];
}

-(void)showMsg:(NSString *)msg
{
    UIAlertView *alertView = [[UIAlertView alloc] initWithTitle:@"Guided Calendar" 
                                                        message:msg 
                                                       delegate:nil 
                                              cancelButtonTitle:@"Ok" 
                                              otherButtonTitles:nil];
    [alertView show];
    [alertView release];
    
}

-(void)deleteEventBasedOnTitle
{
    UIAlertView *alertView = [[UIAlertView alloc] initWithTitle:@"Please Use with caution" 
                                                        message:@"Enter title" 
                                                       delegate:nil 
                                              cancelButtonTitle:@"Cancel" 
                                              otherButtonTitles:@"Ok", nil];
    alertView.alertViewStyle = UIAlertViewStylePlainTextInput;
    alertView.delegate = self;
    UITextField *fld = [alertView textFieldAtIndex:0];
    fld.delegate = self;
    [fld becomeFirstResponder]; 
    [alertView show];
    [alertView release];

}

- (void)alertView:(UIAlertView *)alertView clickedButtonAtIndex:(NSInteger)buttonIndex
{
    if (buttonIndex==1)
    {
        //NSDate *_now = [NSDate date];
        NSDate *_endDate = [self.prayerDate addTimeInterval:D_YEAR * 1];
        
        UITextField *fld = [alertView textFieldAtIndex:0];
        
        int count=0;

        if (fld.text.length!=0)
        {
            count = [self deleteEvent:fld.text withStartDateRange:[self.prayerDate dateAtStartOfDay] andEndDate:_endDate];
        }
        
        if (0==count)[self showMsg:@"Nothing was deleted!"];
        else [self showMsg:[NSString stringWithFormat:@"total deleted: %i", count]];
    }
}

-(void)showCal:(id)sender
{
     [self dismissMenuFromAll];
    
    /*NSDate *_now = [NSDate date];
    NSDate *_endDate = [_now addTimeInterval:D_YEAR * 1];
    
    [self deleteEvent:@"Run before sunset" withStartDateRange:_now andEndDate:_endDate];*/
    UIButton *btn = sender;
    btn.layer.borderWidth = 2.0f;
    
    btn.backgroundColor =  [[UIColor alloc] initWithRed:0.5 green:0.25 blue:0.0 alpha:0.5f];
    EKEventStore *eventStore = [Shared getEventStore];
    
    if (eventStore==nil)
    {
        
        
        return;
    }
    //self.calEventsVC.eventStore = eventStore;//[[EKEventStore alloc] init];
    
    ListOfCalendarsViewController *listOfCal = [[ListOfCalendarsViewController alloc] initWithNibName:@"ListOfCalendarsViewController" bundle: nil andWithEventStore:self.calEventsVC.eventStore];
    listOfCal.delegate = self;
    //listOfCal.view.frame = CGRectMake(0, -500, listOfCal.view.frame.size.width, listOfCal.view.frame.size.height);
    
    //listOfCal.modalPresentationStyle = UIModalPresentationCurrentContext;
    listOfCal.modalTransitionStyle = UIModalTransitionStyleCoverVertical;
        //listOfCal.view.frame = self.view.frame;
    
   /*[UIView beginAnimations:@"ShowPrayer" context:nil];
    [UIView setAnimationDuration:0.5];
    
    self.view.frame = CGRectMake(0, 480, self.view.frame.size.width, self.view.frame.size.height);
    [self.navigationController.view addSubview:listOfCal.view]; 
    listOfCal.view.frame = CGRectMake(0, 44, listOfCal.view.frame.size.width, listOfCal.view.frame.size.height);
    
    [UIView setAnimationCurve:UIViewAnimationCurveEaseOut];
    [UIView commitAnimations];*/
    
    
    //[self.navigationController.view addSubview:listOfCal.view]; 
    
    [self.navigationController presentModalViewController:listOfCal
                                                 animated:YES];
    [listOfCal release];
    
    
    
    //float yloc = [RootViewController getYLocation:[[MyTime alloc] initWithNSDate:_event.startDate] :1.0f ];
    
}

-(void)calendarSelectionDidNotChange:(ListOfCalendarsViewController *)controller
{
    [self performSelector:@selector(updateCalendarCountCaption) withObject:nil afterDelay:0.35f];
}

-(void)calendarItemSelected:(ListOfCalendarsViewController *)controller
{
    if (self._activeMonthView!=nil && controller.bCalendarListIsDirty)
    {
        self._activeMonthView =nil;
        [self._activeMonthView release];
    }
    
    [self.calEventsVC _addEventsBlocks];
    [self performSelector:@selector(updateCalendarCountCaption) withObject:nil afterDelay:0.35f];
}

-(void)storeChanged:(id)sender
{
    //EKEvent *_event = sender;
    //[self.DataNavigator gotoDate:_event.startDate];
    
    [self.calEventsVC _addEventsBlocks];
}

-(void)showCalls
{
    
}


- (void)awakeFromNib
{
    //[self.view addSubview:self.calTableView];
    
}

-(void)gotoNextPrayer
{
    if (_curPrayerIndex==6) _curPrayerIndex=0;
    [self showPrayerTimes:_curPrayerIndex];
    _curPrayerIndex++;
}

-(void)gotoPreviousPrayer
{
    _curPrayerIndex--;
    if (_curPrayerIndex==-1) _curPrayerIndex=6;
    [self showPrayerTimes:_curPrayerIndex];
}

-(void)showPrayerTimes:(int)prayerIndex
{
    /*if ([self.view viewWithTag:9812]!=nil) 
    {
        [[self.view viewWithTag:9812] removeFromSuperview];
    }
    
    UIView *prayerInfoView = [[UIView alloc] initWithFrame:CGRectMake(100, 100, 200, 100)];
    prayerInfoView.backgroundColor = [[UIColor alloc] initWithRed:0.1 green:0.1 blue:0.15 alpha:0.75];
    prayerInfoView.layer.cornerRadius = 10.0;
    prayerInfoView.layer.borderColor = [[UIColor darkGrayColor]CGColor];
    prayerInfoView.layer.borderWidth = 1.0f;
    prayerInfoView.tag = 9812;
    
    UILabel *lbl = [[UILabel alloc] initWithFrame:prayerInfoView.frame];
    lbl.numberOfLines = 5;
    lbl.backgroundColor = [UIColor clearColor];
    //UIButton *btn = [self.prayerPeriodVC.prayerPeriods objectAtIndex:prayerIndex];
    MyTime *curTime = [self.prayerPeriodVC.selectedPrayerTimes objectAtIndex:_curPrayerIndex];
    lbl.text =[NSString stringWithFormat:@"%@ %@",curTime.enPrayerLabel, [curTime toString]];//[btn titleForState:UIControlStateNormal];
    NSLog(@"lblText = %@",curTime.enPrayerLabel);
    lbl.textColor = [UIColor whiteColor];
    
    //[self.view bringSubviewToFront:lbl];
    [prayerInfoView addSubview:lbl];
    [lbl release];
    
    [self.view addSubview:prayerInfoView];
    [prayerInfoView release];
     */
    
    NSMutableArray *ptimes = pf.prayer.times;
   
    MyTime *curTime = [ptimes objectAtIndex:_curPrayerIndex];
    
    float yLoc = [RootViewController getYLocation:curTime :1.0f];
    int index = (int)yLoc / 60;
    
    NSIndexPath *nextIndexPath = [NSIndexPath indexPathForRow:index 
                                                    inSection:0];
    
    [self.calTableView selectRowAtIndexPath:nextIndexPath
                                   animated:YES
                             scrollPosition:UITableViewScrollPositionBottom];
        
}

-(void)refresh
{
    self.prayerDate = [NSDate date];
    self.calEventsVC.curDate = self.prayerDate;
    self.DataNavigator.curDate = self.prayerDate;
    [self.DataNavigator updateDateLabels];
    [self.prayerPeriodVC updateCalcWithDate:self.prayerDate];
    
    [self scrollToCurrentHour];
    [self insertTimePointer];
    
    [self.calEventsVC addEventsBlocks : self.prayerDate];
    
    if (self._activeCalendarListVC!=nil)
    {
        [self._activeCalendarListVC.TableViewList reloadData];
    }
    
    if (self._activeMonthView!=nil)
    {
        [self._activeMonthView.eventsTable reloadData];
    }
    [self updateCalendarCountCaption];
    
}
-(void)addRemoveDateNav:(BOOL)state
{
    /*NSMutableArray *tagsToRemove = [[NSMutableArray alloc ] initWithObjects:@"112", @"113", nil];
    
    for (NSString *curtag in tagsToRemove)
    {
        int iCurTag = [curtag intValue];
        UIView *toRemove = [self.navigationController.view viewWithTag:iCurTag];
        [toRemove removeFromSuperview];
    }
     */
    
    if (state)
    {
        if (self.DataNavigator == nil)
        {
            DateNavigationController *_dateNav = [DateNavigationController insertDateNav:self :self.prayerDate];
            
            [self.dview addSubview:_dateNav.view];
            self.DataNavigator = _dateNav;
            [_dateNav release];
            
            self.DataNavigator.view.layer.masksToBounds = NO;
            //btn.layer.borderWidth = 1.0f;
            
            self.DataNavigator.view.layer.shadowColor = [UIColor blackColor].CGColor;
            self.DataNavigator.view.layer.shadowOpacity = 0.55;
            self.DataNavigator.view.layer.shadowRadius = 8;
            self.DataNavigator.view.layer.shadowOffset = CGSizeMake(3.0f, 3.0f);
            
            
            /*DateNavigationController *dateNav = [[DateNavigationController alloc] 
                                             initWithNibName:@"DateNavigationController" 
                                                      bundle:nil];
        
            dateNav.view.backgroundColor =  [[UIColor alloc] initWithRed:0.10 
                                                               green:0.05 
                                                                blue:0.74 
                                                               alpha:1.0];
        
       
            dateNav.view.frame = CGRectMake(0, 
                                        0, 
                                        320, 
                                        50);
            dateNav.view.tag = 112;
        
            dateNav.curDate = self.prayerDate;//[NSDate date];
            dateNav.delegate = self;
            
        
                    [self.dview addSubview:dateNav.view];
            self.DataNavigator = dateNav;
            [dateNav release];*/
            
        }
        //[self.view addSubview:dateNav.view];
        //[self.view bringSubviewToFront:dateNav.view];
        //[dateNav.view sendSubviewToBack:self.navigationController.navigationBar];
        
        /*[UIView beginAnimations:@"ShowPrayer" context:nil];
        [UIView setAnimationDuration:0.25];
        
        dateNav.view.frame = CGRectMake(0, 0, 320, 50);
        
        [UIView setAnimationCurve:UIViewAnimationCurveEaseOut];
        [UIView commitAnimations];*/
        
        
        //[dateNav release];
        
        /*self.DataNavigator.view.layer.masksToBounds = NO;
        
        self.DataNavigator.view.layer.shadowColor = [UIColor blackColor].CGColor;
        self.DataNavigator.view.layer.shadowOpacity = 0.55;
        self.DataNavigator.view.layer.shadowRadius = 8;
        self.DataNavigator.view.layer.shadowOffset = CGSizeMake(3.0f, 3.0f);*/

        
        
    }
}

- (NSString*)GUIDString 
{
	
    CFUUIDRef theUUID = CFUUIDCreate(NULL);
	
    CFStringRef string = CFUUIDCreateString(NULL, theUUID);
	
    CFRelease(theUUID);
	
    return [(NSString *)string autorelease];
	
}

- (void) updateCalWithGuidance 
{	
	NSOperationQueue *queue = [NSOperationQueue new];
	
	NSInvocationOperation *operation = [[NSInvocationOperation alloc] initWithTarget:self 
																			selector:@selector(loadDataWithOperation) 
																			  object:nil];
	[queue addOperation:operation];
	[operation release];
}

- (void) loadDataWithOperation 
{
    //[[NSTimer alloc] initWithFireDate:[NSDate date] interval:0.1 target:self selector:@selector(processGuidingDatesUI:) userInfo:nil repeats:YES];
	//[self performSelectorOnMainThread:@selector(processGuidingDates) withObject:nil waitUntilDone:NO];
    //
    [self performSelectorInBackground:@selector(processGuidingDates) withObject:nil];
}


-(void)processGuidingDatesUI
{
    UIView *_maskView = [self.DataNavigator.view viewWithTag:123451];
    UIProgressView *_pgrs =( UIProgressView *) [_maskView viewWithTag:35121];
    UILabel *_lbl = (UILabel *) [_maskView viewWithTag:15321];
    
    
    float _curProgress = (float)((float)self._syncCurrentUpdate /(float) self._synctotalUpdates);
    _lbl.text = [NSString stringWithFormat:@"Please wait, updating %i of %i", self._syncCurrentUpdate, self._synctotalUpdates];
    NSLog(@"<<<<<<<<< Nothing yet %i out of %i progrss = %f >>>>>>>>>>>>>", self._syncCurrentUpdate, self._synctotalUpdates, _curProgress);
    
    float greenValue = 0.18f;
    float redValue = 0.18;
    float blueValue=0.18;
    
    if ((int)(_curProgress*100)%3)
    {
        greenValue = 0.20f;
        redValue = 0.20f;
        blueValue = 0.20f;
    }
    else
    {
        greenValue = 0.18f;
        redValue = 0.18f;
        blueValue = 0.18f;
    }
    
    [UIView beginAnimations:@"animateProgressView" context:nil];
    [UIView setAnimationDuration:0.5f];
    _maskView.backgroundColor = [[UIColor alloc] initWithRed:redValue 
                                                       green:greenValue 
                                                        blue:blueValue 
                                                       alpha:0.90f];
    [UIView setAnimationCurve:UIViewAnimationCurveEaseInOut];
    [UIView commitAnimations];

    
    
    _pgrs.progress = _curProgress;
    
    if ( self._syncCurrentUpdate == self._synctotalUpdates)                                 // done and done
    {
        UIActivityIndicatorView *_busy = (UIActivityIndicatorView *)[_maskView viewWithTag:15322];
        [_busy removeFromSuperview];
        NSError *error = nil;
       /* [self._syncEventStore saveCalendar:self._syncEventStore.defaultCalendarForNewEvents 
                                    commit:YES 
                                     error:&error];*/
        //[self._syncEventStore commit:&error];
        
        //[self._syncEventStore refreshSourcesIfNecessary];
        
        //EKCalendar *_cal = self._syncEventStore.defaultCalendarForNewEvents;
        //[_cal refresh];
        
        //[self._syncEventStore release];
        
       // [self._syncEventStore reset];
       // BOOL bLocalCalendar = self._syncEvent.calendar.type == EKCalendarTypeLocal;
        BOOL bLocalCalendar = self._syncEvent.calendar.type == 0 || self._syncEvent.calendar.source.sourceType == 2;
        
        if (bLocalCalendar)
        {
            [self._syncEventStore saveCalendar:self._syncEvent.calendar 
                                        commit:YES 
                                         error:&error];
            
           // [self._syncEventStore commit:&error];
            //EKEventStore *curES = [Shared getEventStore];
            //[curES commit:&error];
            
        }
        
        NSLog(@"**************** >>>>>>>> Calendar Commit Error is %@ <<<<<<<< ***************", error);
        //[self._syncEventStore commit:&error];
        //[self._sy];
        
        [self._progressWatcher invalidate];
        NSLog(@">>>>>>>>>>>>>>>> changes committed!!!!!! ********");
        
        [NSTimer scheduledTimerWithTimeInterval:0.25 
                                         target:self 
                                       selector:@selector(removeProgressfromSuperView) 
                                       userInfo:nil 
                                        repeats:NO];
        //[self._syncEventStore release];
        [self._sycnEventList release];
        
        /*[UIView beginAnimations:@"animateProgressView" context:nil];
        [UIView setAnimationDuration:0.25];
        
        self.view.window.frame = CGRectMake(0, 0, 320, self.view.window.frame.size.height+33);
        _maskView.frame = CGRectMake(0, -43, 320, 33);
        [UIView setAnimationCurve:UIViewAnimationCurveEaseOut];
        [UIView commitAnimations];*/

    }
}

-(void)removeProgressfromSuperView
{
    UIView *_maskView = [self.view.window viewWithTag:123451];
    [_maskView removeFromSuperview];
    [self insertTimePointer];
}

-(int)getApproximatedMinutes:(int)inMinute :(int)nearstNth
{
    int mult= inMinute % nearstNth;   // 42 5 mult = 8
    int diff =inMinute - (mult * nearstNth);
    
    if (diff >= (nearstNth/2))
        return ((mult * nearstNth) + nearstNth);
    else
        return (mult * nearstNth);
}

-(EKEvent *)calculatePrayerForDate:(EKEvent *)curEvent
{
    [self.pf getPrayerTimes:curEvent.startDate];
    NSMutableArray *_prayers =  self.pf.prayerTimes;
    
    MyTime *_curPrayerTime = [_prayers objectAtIndex:self._syncPrayerIndex] ;
    //_curPrayerTime.minute = [self getApproximatedMinutes:_curPrayerTime.minute:5];
    
    //NSLog(@"----> StrID=%@ event on date %@ with prayer time %@  <----", @"", curEvent.startDate, [_curPrayerTime toString]);
    
    int __multiplier = _syncMinutesBeforeOrAfterPrayer * (self._synBeforeOrAfter?1:-1);
    
    curEvent.startDate = [[_curPrayerTime getNSDate] addTimeInterval:D_MINUTE * __multiplier];//_syncMinutesBeforeOrAfterPrayer];
    curEvent.endDate = [curEvent.startDate addTimeInterval:D_MINUTE * self._syncEventDuration];
    
    return curEvent;
}

-(NSMutableArray *)updateEventListWithCalculations:(NSMutableArray *)eventList
{
    NSMutableArray *newArr = [[NSMutableArray alloc] initWithCapacity:eventList.count];
    
    for (EKEvent *curEvent in eventList)
    {
        EKEvent *_curEvent = [self calculatePrayerForDate:curEvent];
        curEvent.startDate = _curEvent.startDate;
        curEvent.endDate = _curEvent.endDate;
        
        [newArr addObject:curEvent];
    }
    
    return newArr;
}
-(void)processGuidingDates
{
    
    NSError *error = nil;
    
    //UIView *_maskView = [self.navigationController.view.superview viewWithTag:123451];
    
    //UIProgressView *_progr = (UIProgressView *)[_maskView viewWithTag:35121];
    //int total = [self._sycnEventList count];
   // int count = 0;
    
    //[self removeEventChangeNotificationObserver];
    
    BOOL bLocalCalendar = self._syncEvent.calendar.type == 0 || self._syncEvent.calendar.source.sourceType == 2;// || EKCa;
    //self._sycnEventList = [self updateEventListWithCalculations:self._sycnEventList];
    //EKEventStore *curES = [Shared getEventStore];
    
    for (EKEvent *curEvent in self._sycnEventList)
    {
        EKEvent *_curEvent = [self calculatePrayerForDate:curEvent];
        curEvent.startDate = _curEvent.startDate;
        curEvent.endDate = _curEvent.endDate;
        
        NSLog(@"*** >>>> ID = %@", curEvent.eventIdentifier);
        
        [self._syncEventStore saveEvent:curEvent 
                                   span:EKSpanThisEvent 
                                 commit:!bLocalCalendar
                                  error:&error];
        self._syncCurrentUpdate++;
        
    }
        
    //[self addEventChangeNotificationObserver];
    return;
        
    for (EKEvent *curEvent in self._sycnEventList)
    {
        /*[self.pf getPrayerTimes:curEvent.startDate];
        NSMutableArray *_prayers =  self.pf.prayerTimes;
        
        MyTime *_curPrayerTime = [_prayers objectAtIndex:self._syncPrayerIndex] ;
        
        //NSLog(@"----> StrID=%@ event on date %@ with prayer time %@  <----", @"", curEvent.startDate, [_curPrayerTime toString]);
        
        int __multiplier = _syncMinutesBeforeOrAfterPrayer * (self._synBeforeOrAfter?1:-1);
        
        curEvent.startDate = [[_curPrayerTime getNSDate] addTimeInterval:D_MINUTE * __multiplier];//_syncMinutesBeforeOrAfterPrayer];
        curEvent.endDate = [curEvent.startDate addTimeInterval:D_MINUTE * self._syncEventDuration];
         */
        EKEvent *_curEvent = [self calculatePrayerForDate:curEvent];
        curEvent.startDate = _curEvent.startDate;
        curEvent.endDate = _curEvent.endDate;
        //curEvent.eventIdentifier = self._syncEvent.eventIdentifier;
        if (curEvent.calendar.type != EKCalendarTypeLocal)
        {
            [self._syncEventStore saveEvent:curEvent 
                                       span:EKSpanThisEvent 
                                    commit:YES 
                                      error:&error];
            
        }
        else 
        {
            [self._syncEventStore saveEvent:curEvent 
                                       span:EKSpanThisEvent 
                                     commit:NO 
                                      error:&error];
        }
        //NSLog(@"\n >>> Event id 1 %@ \n>>> Event id 2 %@", self._syncEvent.eventIdentifier, curEvent.eventIdentifier);
        /*[self._syncEventStore saveEvent:curEvent 
                                   span:EKSpanThisEvent 
                                 commit:NO 
                                  error:&error];*/
        //[self._syncEventStore.defaultCalendarForNewEvents ];
        //[_curEvent release];
        
        self._syncCurrentUpdate++;//= self._syncCurrentUpdate + 1;
        //NSLog(@"----> StrID=%@ event on date %@ with prayer time %@  curProgress = %i<----", @"", curEvent.startDate, [_curPrayerTime toString], self._syncCurrentUpdate);
        
        /*if (_syncCurrentUpdate % 30)
        {
            [self._syncEventStore saveCalendar:self._syncEventStore.defaultCalendarForNewEvents commit:YES error:&error];
        }*/
        //count++;
        //float _progressValue = (float) count/total;
       // NSLog(@"_progressValue=%f", _progressValue);
        //[_progr setProgress:_progressValue];
        //[_maskView ];
    }
    [self addEventChangeNotificationObserver];
}

/* throw away code to delete events based on title, and date range*/
-(int)deleteEvent:(NSString *)eventTitle withStartDateRange:(NSDate *)startDate andEndDate:(NSDate *)endDate
{
    //EKEvent *event = [EKEvent eventWithEventStore:self.calEventsVC.eventStore];
    
    NSError *error = nil;
    self._syncEventStore =[Shared getEventStore];//[[EKEventStore alloc] init];//self.calEventsVC.eventStore;
    
    //NSString *eventTitle = @"Cool prayer time ...";
    
    NSArray *_cals = [NSArray arrayWithObject:[self._syncEventStore defaultCalendarForNewEvents]];
    
    NSPredicate *predicate = [self._syncEventStore predicateForEventsWithStartDate:startDate//[NSDate date] 
                                                                           endDate:endDate//[[NSDate date] addTimeInterval:D_YEAR * 1] 
                                                                         calendars:nil];//nil_cals]; 
    
    //[_cals release];
    
    // Fetch all events that match the predicate.
    NSArray *events = [self._syncEventStore eventsMatchingPredicate:predicate];
    NSMutableArray *eventsArray = [[NSMutableArray alloc] init];
    
    NSPredicate *_anyPred = [NSPredicate predicateWithFormat:[NSString stringWithFormat:@"title == '%@'", eventTitle]];
    NSArray *_retArray = [events filteredArrayUsingPredicate:_anyPred];
    
    for (EKEvent *_eventTodelet in _retArray)
    {
        [self._syncEventStore  removeEvent:_eventTodelet span:EKSpanThisEvent error:&error];
    }
    
    return [_retArray count];
}

-(void)cancelled:(AddPrayerEventViewController *)addPrayerEventViewController
{
    //self.view.window.rootViewController = self;
    //self.detailViewController.event = nil;
    //self.detailViewController = nil;
    //[self.detailViewController release];
    //self.detailViewController.event = addPrayerEventViewController.curEvent;
    //self.detailViewController.event.title = self._curEditEventTitle;
    //self.detailViewController.event.location = self._curEditEventLocation;
    //self.detailViewController.event.notes = self._curEditEventNote;
    //self.detailViewController.event = addPrayerEventViewController.curEvent;*/
    //[self loadEventVCForEventEdit:addPrayerEventViewController.curEvent :self];
}

-(void)pickedEventOptions:(AddPrayerEventViewController *)addPrayerEventViewController
{
    self._syncAddPrayerEventViewController = addPrayerEventViewController;
    self._syncEventStore =[Shared getEventStore];//[[EKEventStore alloc] init];//self.calEventsVC.eventStore;
    //[self._syncEventStore reset];
    int _eventGap = addPrayerEventViewController.bufferPeriod==0?5:addPrayerEventViewController.bufferPeriod;
    
    self._synBeforeOrAfter= addPrayerEventViewController.iBeforeOrAfer>0;
    self._syncPrayerIndex = addPrayerEventViewController.pickedPrayer;
    self._syncMinutesBeforeOrAfterPrayer = _eventGap;
    self._syncEventDuration = addPrayerEventViewController.duration;
    self._syncCurrentUpdate = 0;
    self._syncEvent = addPrayerEventViewController.curEvent;
    
    // if modify mode, first delete existing one; lets start clean
    [self deletePickedEvent:!addPrayerEventViewController.bRepeatEnabled];
    
    
    //eventWithEventStore
    
    EKEvent *event = [EKEvent eventWithEventStore:self._syncEventStore];
    
    MyTime *_prayerTime = [self.prayerPeriodVC.prayerTimes objectAtIndex:addPrayerEventViewController.pickedPrayer] ;
    
    NSError *error = nil;
    //[event setEventIdentifier:[self GUIDString]];
    event.title = addPrayerEventViewController.strTitle;//@"Cool prayer time ...";
    //event.calendar = self._syncEventStore.defaultCalendarForNewEvents;
    NSArray *cals = [Shared getCaledandar];
    EKCalendar *__pickedCal = nil;
    if (self._syncAddPrayerEventViewController.pickedCalendar==-1)
    {
        __pickedCal = [Shared getDefaultCalendar]; 
    }
    else
    {
        __pickedCal = [cals objectAtIndex:self._syncAddPrayerEventViewController.pickedCalendar];
    }
    
    event.calendar = __pickedCal;
    //event.startDate =[[_prayerTime getNSDate] addTimeInterval:D_MINUTE * _eventGap];
    //event.endDate = [event.startDate addTimeInterval:D_MINUTE * [addPrayerEventViewController.txtDuration.text intValue]];
    
    //addController.event = event;
    event.notes = addPrayerEventViewController.strNote;//[_prayerTime toString];
    event.location = addPrayerEventViewController.strLocation;
    event.startDate = addPrayerEventViewController.startDate;
    
    //event.attendees = [[NSArray alloc] initWithObjects:addPrayerEventViewController._contact, nil];
    
    //[event a
    
    //event.recurrenceRule = EKRecurrenceFrequencyDaily;
    
    // let's handle th alert
    if (addPrayerEventViewController.pickedAlarmOptions>0)
    {
        int alartValue = [[[addPrayerEventViewController.alertOptionsValues componentsSeparatedByString:@","] objectAtIndex:addPrayerEventViewController.pickedAlarmOptions] intValue] * -1 * D_MINUTE;
        NSMutableArray *myAlarmsArray = [[NSMutableArray alloc] init];
        EKAlarm *alarm1 = [EKAlarm alarmWithRelativeOffset:alartValue]; 
        
        [myAlarmsArray addObject:alarm1];
        event.alarms = myAlarmsArray;
        [myAlarmsArray release];
    }
    
        
    if (addPrayerEventViewController.bRepeatEnabled)
    {
        EKRecurrenceEnd *endRec = [EKRecurrenceEnd recurrenceEndWithEndDate:addPrayerEventViewController.endDate];//[event.startDate addTimeInterval:D_YEAR * 1]];
        EKRecurrenceRule *recRule = nil;//[[EKRecurrenceRule alloc] initRecurrenceWithFrequency:EKRecurrenceFrequencyDaily interval:1 end:endRec];

        switch (addPrayerEventViewController.pickedRepeatOption) 
        {
            case 1: // daily
            {
                recRule = [[EKRecurrenceRule alloc] initRecurrenceWithFrequency:EKRecurrenceFrequencyDaily 
                                                                       interval:1 
                                                                            end:endRec];
                break;
            }  
            case 2: // weekly
            {
                recRule = [[EKRecurrenceRule alloc] initRecurrenceWithFrequency:EKRecurrenceFrequencyWeekly 
                                                                       interval:1 
                                                                            end:endRec];
                break;
            }
            case 3: // 2 weeks
            {
                recRule = [[EKRecurrenceRule alloc] initRecurrenceWithFrequency:EKRecurrenceFrequencyWeekly 
                                                                       interval:2 
                                                                            end:endRec];
                break;
            }
            case 4: // 1 months
            {
                recRule = [[EKRecurrenceRule alloc] initRecurrenceWithFrequency:EKRecurrenceFrequencyMonthly 
                                                                       interval:1 
                                                                            end:endRec];
                break;
            }
            case 5: // 1 year
            {
                recRule = [[EKRecurrenceRule alloc] initRecurrenceWithFrequency:EKRecurrenceFrequencyYearly 
                                                                       interval:1 
                                                                            end:endRec];
                break;
            }
            default:
                break;
        }
        NSArray *recRules = [[NSArray alloc] initWithObjects:recRule, nil];
        
        event.recurrenceRules = recRules;//recRule;
        [recRule release];
    }
    
   
    // if (self.calEventsVC.defaultCalendar ==  event.calendar) {
    //[self.calEventsVC.eventsList addObject:event];
    //}
    //event.alarms
    EKEvent *_event = [self calculatePrayerForDate:event];
    self._syncEvent = _event;
    [self._syncEventStore saveEvent:_event span:EKSpanThisEvent error:&error];
    
    PrayerEvent *prayerEvent = [[PrayerEvent alloc] initWithEventId:event.eventIdentifier 
                                                     andPrayerIndex:self._syncPrayerIndex
                                               andWithBeforeOrAfter:self._synBeforeOrAfter 
                                                    andWithDuration:self._syncEventDuration 
                                                  andWithGapAmmount:self._syncMinutesBeforeOrAfterPrayer];
    
    prayerEvent.m_repeatOption = addPrayerEventViewController.pickedRepeatOption;
    prayerEvent.m_alertOption = addPrayerEventViewController.pickedAlarmOptions;
    
    [prayerEvent savePrayerEvent];
    [prayerEvent release];
    
    if (addPrayerEventViewController.bRepeatEnabled)
    {
        NSString *strID = event.eventIdentifier;
        //[self.calTableView reloadData];
        
        EKCalendar *__pickedCal = [cals objectAtIndex:self._syncAddPrayerEventViewController.pickedCalendar];//[self._syncEventStore calendarWithIdentifier:(NSString *)
        
        //NSArray *_cals = [NSArray arrayWithObject:__pickedCal];//[self._syncEventStore defaultCalendarForNewEvents]];
        NSArray *_cals = [[NSArray alloc] initWithObjects:__pickedCal, nil];;
        NSPredicate *predicate = [self._syncEventStore predicateForEventsWithStartDate:event.startDate 
                                                                               endDate:addPrayerEventViewController.endDate
                                                                                calendars:_cals]; 
        
        //[_cals release];
        
        // Fetch all events that match the predicate.
        NSArray *events = [self._syncEventStore eventsMatchingPredicate:predicate];
        NSMutableArray *eventsArray = [[NSMutableArray alloc] init];
        
        NSPredicate *_anyPred = [NSPredicate predicateWithFormat:[NSString stringWithFormat:@"eventIdentifier='%@'", strID]];
        NSArray *_retArray = [events filteredArrayUsingPredicate:_anyPred];
        
        self._sycnEventList = [[NSMutableArray alloc] initWithArray:_retArray];
        
        //[self._sycnEventList initWithArray:_retArray];
        
        
        self._synctotalUpdates = [self._sycnEventList count];
        
        UIView *_viewToWait = [[UIView alloc] initWithFrame:self.DataNavigator.view.frame];//CGRectMake(60, 130, 200, 200)];
        _viewToWait.backgroundColor = [[UIColor alloc] initWithRed:0.15 green:0.15 blue:0.15 alpha:0.50f];
        _viewToWait.tag = 123451;
        _viewToWait.layer.borderColor = [[UIColor blackColor] CGColor];
        //_viewToWait.layer.cornerRadius = 10.0f;
        _viewToWait.layer.borderWidth = 1.0f;
        
        UILabel *_lbl = [[UILabel alloc] initWithFrame:CGRectMake(5, 5, 280, 30)];
        _lbl.backgroundColor = [UIColor clearColor];
        _lbl.textColor = [UIColor whiteColor];
        _lbl.numberOfLines = 10;
        _lbl.textAlignment = UITextAlignmentCenter;
        _lbl.text = @"Please wait, updating ...";
        _lbl.font = [UIFont systemFontOfSize:18.f];
        _lbl.tag = 15321;
        
        UIProgressView *_prgs = [[UIProgressView alloc] initWithFrame:CGRectMake(5, 35, 310, 13)];
        _prgs.progress = 0.0f;
        //_prgs.progressViewStyle = UIProgressViewStyleBar;
        _prgs.tag = 35121;
        
        UIActivityIndicatorView *_busy = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:UIActivityIndicatorViewStyleWhite];
        _busy.frame = CGRectMake(300, 20, 0, 0);
        _busy.tag = 15322;
        [_busy startAnimating];
        
        [_viewToWait addSubview:_lbl];
        [_viewToWait addSubview:_prgs];
        [_lbl release];
        [_viewToWait addSubview:_busy];
        [_busy release];
        [self.DataNavigator.view addSubview:_viewToWait];
        [_viewToWait release];
        
        [self performSelectorOnMainThread:@selector(watchProgress) withObject:nil waitUntilDone:NO];    // UI on the main thread
        
        [NSTimer scheduledTimerWithTimeInterval:0.1                                                     // Background thread for updating events
                                         target:self 
                                       selector:@selector(updateCalWithGuidance) 
                                       userInfo:nil 
                                        repeats:NO];
    }
    
    
}

-(void)watchProgress
{
    self._progressWatcher = [NSTimer scheduledTimerWithTimeInterval:0.1 
                                                             target:self 
                                                           selector:@selector(processGuidingDatesUI) 
                                                           userInfo:nil 
                                                            repeats:YES];
    
}

-(void)removeNewEventViewMenu
{
    [[self.navigationController.view viewWithTag:TAG_NEWEVENTVIEW] removeFromSuperview];
}

-(void)dissmissNewEventView:(Overlay *)oview
{
    [[self.navigationController.view viewWithTag:TAG_MASKVIEW] removeFromSuperview];
    [self performSelector:@selector(removeNewEventViewMenu) withObject:nil afterDelay:0.25f];
    UIView *eView = [self.navigationController.view viewWithTag:TAG_NEWEVENTVIEW] ;
    
    [UIView beginAnimations:@"ShowDPV" context:nil];
    [UIView setAnimationDuration:0.25];
    
    eView.alpha = 0.0f;
       
    [UIView setAnimationCurve:UIViewAnimationCurveEaseIn];
    [UIView commitAnimations];
}

-(void)showNewEventMenu
{
    // lets make sure we have only one instance of it regardless
    UIView *viewToTest = [self.navigationController.view viewWithTag:TAG_NEWEVENTVIEW];
    if (viewToTest!=nil) 
    {
        return;
    }
    
   // [self dismissMenuFromAll];
    NewEventViewController *controller = [[NewEventViewController alloc] initWithNibName:@"NewEventViewController" bundle:nil];
    controller.delegate = self;
    controller.view.tag = TAG_NEWEVENTVIEW;
    
    controller.view.layer.masksToBounds = NO;
    //self.layer.borderWidth = 1.0f;
    
    controller.view.layer.shadowColor = [UIColor blackColor].CGColor;
    controller.view.layer.shadowOpacity = 0.75;
    controller.view.layer.shadowRadius = 8.0f;
    controller.view.layer.shadowOffset = CGSizeMake(6.0f, 6.0f);
    
    //320-controller.view.frame.size.width
    controller.view.frame = CGRectMake(2, 52, controller.view.frame.size.width, controller.view.frame.size.height);
    Overlay *_mask = [self showOverlay];
    _mask.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.25f];
    _mask.bDissmissNewEventView = YES;
    _mask.viewsToRemove = [[NSMutableArray alloc] initWithObjects:[NSString stringWithFormat:@"%i", TAG_NEWEVENTVIEW], nil];
    [self.navigationController.view addSubview:_mask];
    //[_mask release];
    
    [self.navigationController.view addSubview:controller.view];
    //[controller release];
    
}

-(void)prayerEventListViewController:(PrayerEventListViewController *)controller createNewPrayerEvent:(BOOL)create
{
    [self dismissModalViewControllerAnimated:YES];
    [self performSelector:@selector(invokeAddPrayerEvent:) withObject:controller afterDelay:0.5f];
}

-(void)invokeAddPrayerEvent:(id)sender
{
    PrayerEventListViewController *controller = sender;
    [self loadNewPrayerEvent:(controller.prayerEventTypes.selectedSegmentIndex==0)?2:controller.prayerEventTypes.selectedSegmentIndex-1]; 
}

-(void)loadNewPrayerEvent
{
    [self loadNewPrayerEvent:2];
}

-(void)loadNewPrayerEvent:(int )prayerToPick
{
    //BOOL bEventStoreIsReady = [Shared getEventStore]!=nil;
    
    if ([Shared grantedAccessToCalendar])
    {
    
        AddPrayerEventViewController *addPrayerEvent = [[AddPrayerEventViewController alloc] initWithNibName:@"AddPrayerEventViewController" bundle:nil];
        addPrayerEvent.delegate = self;
        addPrayerEvent._activeDate = self.prayerDate;
        addPrayerEvent.startDate = self.prayerDate;
        addPrayerEvent.pickedPrayer = prayerToPick;
        addPrayerEvent.duration = 60;
        addPrayerEvent.iBeforeOrAfer = 1;
        addPrayerEvent.bufferPeriod = 10;
        
        addPrayerEvent.bEventNotAccessible = [Shared getEventStore]!=nil;
        
        UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:addPrayerEvent];
        [self presentModalViewController:nav
                                animated:YES];
    }
    else
    {
        [self showNoAccessToCalendarView];
    }
}

-(void)showNoAccessToCalendarView
{
    UIView *qview = [self.view viewWithTag:TAG_LOCKEDVIEW];
    if (qview==nil)
    {
        qview = [[UIView alloc] initWithFrame:self.view.frame];
        qview.backgroundColor = [UIColor colorWithPatternImage:[UIImage imageNamed:@"eventUnlockedEvent.png"]];
        qview.tag=TAG_LOCKEDVIEW;
        
        
        UIButton *btn = [[UIButton alloc] initWithFrame:CGRectMake(60, 50, 200, 44)];//[UIButton buttonWithType:UIButtonTypeCustom]
        
        [btn setTitle:@"Dismiss" forState:UIControlStateNormal];
        [btn setTitleColor:[UIColor lightGrayColor] forState:UIControlStateNormal];
        //[btn setBackgroundColor:[UIColor lightGrayColor]];
        btn.layer.borderColor = [UIColor lightGrayColor].CGColor;
        btn.layer.borderWidth=0.75f;
        btn.layer.cornerRadius=5.0f;
        
        [btn addTarget:self action:@selector(dismissMe:) forControlEvents:UIControlEventTouchUpInside];
        
        [qview addSubview:btn];
        [btn release]; 
        
        [self.view addSubview:qview];
        [qview release];
    }
}

-(void)dismissMe:(id)sender
{
    UIView *qview = [self.view viewWithTag:TAG_LOCKEDVIEW];
    [qview removeFromSuperview];
    
    self.curSavedSettings.bAlreadyShowWarningAboutGrantingAccessToCalendar = YES;
    [self.curSavedSettings saveSettings];
    
}

-(void)newEventPrayerCreated:(NewEventViewController *)controller
{
    [controller.view removeFromSuperview];
    [[self.navigationController.view viewWithTag:TAG_MASKVIEW] removeFromSuperview];
    
    [self loadNewPrayerEvent];
   
}

-(void)newEventCreated:(NewEventViewController *)controller
{
    [controller.view removeFromSuperview];
    [[self.navigationController.view viewWithTag:TAG_MASKVIEW] removeFromSuperview];
    
    if ([Shared grantedAccessToCalendar])
    {
        EKEvent *event = [EKEvent eventWithEventStore:self.calEventsVC.eventStore];
        
        EKEventEditViewController *addController = [[EKEventEditViewController alloc] initWithNibName:nil bundle:nil];
        //addController.event.startDate = self.prayerDate;
        addController.navigationBar.tintColor = [Shared getCommonColor];//[UIColor blackColor];//self.navigationController.navigationBar.tintColor;
        // set the addController's event store to the current event store.
        addController.eventStore = self.calEventsVC.eventStore;
        
        NSDate *_now = [NSDate date];
        //int __hour = [_now hour];
        int __min = [_now minute];
        
        if (__min!=0)
            [_now addTimeInterval:D_HOUR * 1];
        
        NSCalendar* cal = [NSCalendar currentCalendar];
        
        NSDateComponents *components = [[NSCalendar currentCalendar] components:NSDayCalendarUnit | NSMonthCalendarUnit | NSYearCalendarUnit fromDate:self.prayerDate];
        
        [components setHour:[_now hour]];
        [components setMinute:0];
        
        event.startDate = [cal dateFromComponents:components];
        event.endDate = [event.startDate addTimeInterval:D_HOUR * 1];
        addController.event = event;
        
        [self presentModalViewController:addController animated:YES];
        
        addController.editViewDelegate = self;
        [addController release];
    }
    else
    {
        [self showNoAccessToCalendarView];
    }

    
}

// If event is nil, a new event is created and added to the specified event store. New events are 
// added to the default calendar. An exception is raised if set to an event that is not in the 
// specified event store.
- (void)addEvent:(id)sender 
{
    UISegmentedControl *sc = sender;
    
   /* EKEventEditViewController *addController = [[EKEventEditViewController alloc] initWithNibName:nil bundle:nil];
    //addController.event.startDate = self.prayerDate;
    addController.navigationBar.tintColor = self.navigationController.navigationBar.tintColor;
    // set the addController's event store to the current event store.
    addController.eventStore = self.calEventsVC.eventStore;*/
    
    EKEvent *event = [EKEvent eventWithEventStore:self.calEventsVC.eventStore];
    //event.startDate
    if (sc.selectedSegmentIndex == 0)
    {
        AddPrayerEventViewController *addPrayerEvent = [[AddPrayerEventViewController alloc] initWithNibName:@"AddPrayerEventViewController" bundle:nil];
        addPrayerEvent.delegate = self;
        addPrayerEvent._activeDate = self.prayerDate;
        addPrayerEvent.startDate = self.prayerDate;
        addPrayerEvent.pickedPrayer = 2;
        addPrayerEvent.duration = 60;
        addPrayerEvent.iBeforeOrAfer = 1;
        addPrayerEvent.bufferPeriod = 10;
        
        
        UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:addPrayerEvent];
        //addPrayerEvent.navController = nav;
        
        //UINavigationController *navController = [[UINavigationController alloc] initWithRootViewController:addPrayerEvent];
        //addPrayerEvent.navController = navController;
        //self.window.rootViewController = addPrayerEvent.navController ;
        //self.view.window.rootViewController = addPrayerEvent;
        //addPrayerEvent.navController = [[UINavigationController alloc] initWithRootViewController:addPrayerEvent];
        [self presentModalViewController:nav
                                animated:YES];
        //[addPrayerEvent release];
        //[nav release];
        //addPrayerEvent.view.frame = CGRectMake(0, 680, 320, 680);
       // [self.navigationController pushViewController:addPrayerEvent animated:NO];
        
        /*[UIView beginAnimations:@"ShowDPV" context:nil];
        [UIView setAnimationDuration:0.5];
        
        addPrayerEvent.view.frame = CGRectMake(0, 0, 320, 680);
        
        [UIView setAnimationCurve:UIViewAnimationCurveEaseIn];
        [UIView commitAnimations];
         */
        
        
        //[self.navigationController presentModalViewController:addPrayerEvent animated:YES];
        return;
        NSError *error = nil;
        
        self._syncEventStore =self.calEventsVC.eventStore;
        
        MyTime *_prayerTime = [self.prayerPeriodVC.prayerTimes objectAtIndex:3] ;
        
        //[event setEventIdentifier:[self GUIDString]];
        event.title = @"Cool prayer time ...";
        event.calendar = self._syncEventStore.defaultCalendarForNewEvents;
        event.startDate =[[_prayerTime getNSDate] addTimeInterval:D_MINUTE * 10];
        event.endDate = [event.startDate addTimeInterval:D_HOUR * 1];
        //addController.event = event;
        event.notes = [_prayerTime toString];
        //event.recurrenceRule = EKRecurrenceFrequencyDaily;
        
        EKRecurrenceEnd *endRec = [EKRecurrenceEnd recurrenceEndWithEndDate:[event.startDate addTimeInterval:D_YEAR * 1]];
        EKRecurrenceRule *recRule = [[EKRecurrenceRule alloc] initRecurrenceWithFrequency:EKRecurrenceFrequencyDaily interval:1 end:endRec];
        
        //event.recurrenceRule = recRule;
        NSArray *recRules = [[NSArray alloc] initWithObjects:recRule, nil];
        event.recurrenceRules = recRules;
        [recRule release];
        [recRules release];
        
       // if (self.calEventsVC.defaultCalendar ==  event.calendar) {
            //[self.calEventsVC.eventsList addObject:event];
        //}
        [self._syncEventStore saveEvent:event span:EKSpanThisEvent error:&error];
        //[self._syncEventStore saveEvent:event span:EKSpanThisEvent commit:NO error:&error];
        
        //[self.calEventsVC addEventsBlocks:self.prayerDate];
        
        NSString *strID = event.eventIdentifier;
        //[self.calTableView reloadData];
        
        NSArray *_cals = [NSArray arrayWithObject:[self._syncEventStore defaultCalendarForNewEvents]];
        
        NSPredicate *predicate = [self._syncEventStore predicateForEventsWithStartDate:event.startDate 
                                                                                      endDate:[event.endDate addTimeInterval:D_YEAR * 1] 
                                                                                    calendars:_cals]; 
        
       //[_cals release];
        
        // Fetch all events that match the predicate.
        NSArray *events = [self._syncEventStore eventsMatchingPredicate:predicate];
        NSMutableArray *eventsArray = [[NSMutableArray alloc] init];
        
        NSPredicate *_anyPred = [NSPredicate predicateWithFormat:[NSString stringWithFormat:@"eventIdentifier == '%@'", strID]];
        NSArray *_retArray = [events filteredArrayUsingPredicate:_anyPred];
        
        self._sycnEventList = [[NSMutableArray alloc] initWithArray:_retArray];

        //[self._sycnEventList initWithArray:_retArray];
        self._synBeforeOrAfter= NO;
        self._syncPrayerIndex = 3;
        self._syncMinutesBeforeOrAfterPrayer = 10;
        
        UIView *_viewToWait = [[UIView alloc] initWithFrame:self.navigationController.view.superview.frame];
        _viewToWait.backgroundColor = [[UIColor alloc] initWithRed:0.1 green:0.1 blue:0.1 alpha:0.5f];
        _viewToWait.tag = 123451;
        
        UILabel *_lbl = [[UILabel alloc] initWithFrame:CGRectMake(80, 220, 200, 30)];
        _lbl.backgroundColor = [UIColor clearColor];
        _lbl.textColor = [UIColor whiteColor];
        _lbl.textAlignment = UITextAlignmentCenter;
        _lbl.text = @"Please wait ....";
        _lbl.tag = 15321;
        
        UIProgressView *_prgs = [[UIProgressView alloc] initWithFrame:CGRectMake(20, 150, 280, 30)];
        _prgs.progress = 0.0f;
        _prgs.tag = 35121;
        
        [_viewToWait addSubview:_lbl];
        [_viewToWait addSubview:_prgs];
        [_lbl release];
        [self.navigationController.view.superview addSubview:_viewToWait];
        [_viewToWait release];
        
       
        /*NSTimer *_timerToUpdate = [NSTimer scheduledTimerWithTimeInterval:0.1 
                                                                   target:self 
                                                                 selector:@selector(processGuidingDates) 
                                                                 userInfo:nil 
                                                                  repeats:NO];*/
        
        [self updateCalWithGuidance];
        //[self processGuidingDates];
        
        /*
        
        for (EKEvent *curEvent in _retArray)
        {
           // if ([curEvent.eventIdentifier isEqualToString:strID])
           //{
                [self.pf calculateWithDate:curEvent.startDate];
                NSMutableArray *_prayers =  self.pf.prayerTimes;
                
                MyTime *_curPrayerTime = [_prayers objectAtIndex:3] ;
                
                NSLog(@"----> StrID=%@ event on date %@ with prayer time %@  <----", strID, curEvent.startDate, [_curPrayerTime toString]);
                
                curEvent.startDate = [[_curPrayerTime getNSDate] addTimeInterval:D_MINUTE * 10];
                curEvent.endDate = [curEvent.startDate addTimeInterval:D_HOUR * 1];
                //curEvent.notes = [_curPrayerTime toString];
                //[eventsArray addObject:curEvent];
                //self._sycnEventList = eventsArray;
               [self.calEventsVC.eventStore saveEvent:curEvent span:EKSpanThisEvent error:&error];
            //}
        }
        //self._sycnEventList = eventsArray;
        //EKEvent *newEvent = [self.calEventsVC.eventStore eventWithIdentifier:strID];
        //[n ];
         */
        
    }
    else if (sc.selectedSegmentIndex == 1)
    {
        // When add button is pushed, create an EKEventEditViewController to display the event.
        /*EKEventEditViewController *addController = [[EKEventEditViewController alloc] initWithNibName:nil bundle:nil];
        //addController.event.startDate = self.prayerDate;
        addController.navigationBar.tintColor = self.navigationController.navigationBar.tintColor;
        // set the addController's event store to the current event store.
        addController.eventStore = self.calEventsVC.eventStore;
        
        EKEvent *event = [EKEvent eventWithEventStore:self.calEventsVC.eventStore];*/
        
        EKEventEditViewController *addController = [[EKEventEditViewController alloc] initWithNibName:nil bundle:nil];
        //addController.event.startDate = self.prayerDate;
        addController.navigationBar.tintColor = [Shared getCommonColor];//[UIColor blackColor];//self.navigationController.navigationBar.tintColor;
        // set the addController's event store to the current event store.
        addController.eventStore = self.calEventsVC.eventStore;
        
        NSDate *_now = [NSDate date];
        //int __hour = [_now hour];
        int __min = [_now minute];
        
        if (__min!=0)
            [_now addTimeInterval:D_HOUR * 1];
        
        NSCalendar* cal = [NSCalendar currentCalendar];
        
        NSDateComponents *components = [[NSCalendar currentCalendar] components:NSDayCalendarUnit | NSMonthCalendarUnit | NSYearCalendarUnit fromDate:self.prayerDate];
        
        [components setHour:[_now hour]];
        [components setMinute:0];
        
        event.startDate = [cal dateFromComponents:components];
        event.endDate = [event.startDate addTimeInterval:D_HOUR * 1];
        addController.event = event;
        
        [self presentModalViewController:addController animated:YES];
        
        addController.editViewDelegate = self;
        [addController release];
        
        //UITableView *eventTableView = [[addController.view subviews]objectAtIndex:0];
        
        //eventTableView.backgroundColor = [UIColor viewFlipsideBackgroundColor];
        
        // present EventsAddViewController as a modal view controller
        
    }
   /* [self presentModalViewController:addController animated:YES];
    
    addController.editViewDelegate = self;
    [addController release];*/
   
}

-(void)monthViewpickedEvent:(MonthViewController *)controller: (EKEvent *)event
{
    [self loadEventVCForEventEdit:event:controller];
}

-(void)calendarEditEvent:(CalendarListViewController *)controller:(EKEvent *)curEvent
{
    [self loadEventVCForEventEdit:curEvent:controller];
    /*
    self.detailViewController = [[EKEventViewController alloc] initWithNibName:nil bundle:nil];			
    self.detailViewController.event = curEvent;
    self.detailViewController.navigationController.navigationBar.tintColor = [Shared getCommonColor];
    self.detailViewController.allowsEditing = YES;
    
    [self.navigationController pushViewController:self.detailViewController animated:YES];*/
    
}
-(void)calendarDeleteEvent:(CalendarListViewController *)controller:(EKEvent *)curEvent
{
    
}

-(void)editPrayerItem:(id)sender
{
    NSLog(@"Cool, it worked :)");
    
    PrayerEvent *prayerEvent = [[PrayerEvent alloc] initWithString:self.detailViewController.event.eventIdentifier];
    
    AddPrayerEventViewController *addPrayerEvent = [[AddPrayerEventViewController alloc] initWithNibName:@"AddPrayerEventViewController" bundle:nil andWithPrayerEvent:prayerEvent andWithEvent:self.detailViewController.event];//[[AddPrayerEventViewController alloc] initWithNibName:@"AddPrayerEventViewController" bundle:nil];
    addPrayerEvent.curEvent = self.detailViewController.event;
    addPrayerEvent.delegate = self;
    addPrayerEvent._activeDate = self.detailViewController.event.startDate;
    addPrayerEvent.startDate = self.detailViewController.event.startDate;
    addPrayerEvent.pickedPrayer = prayerEvent.prayerIndex;
    addPrayerEvent.duration = prayerEvent.duration;
    addPrayerEvent.iBeforeOrAfer = prayerEvent.beforeOrAfter;
    addPrayerEvent.bufferPeriod = prayerEvent.gapAmount;
    addPrayerEvent.bEditMode = YES;
    
    
    addPrayerEvent._activeEventViewController = self.detailViewController;
    
    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:addPrayerEvent];
    [self presentModalViewController:nav
                            animated:YES];
    
    /*EKEventEditViewController *editView = [[EKEventEditViewController alloc] initWithNibName:nil bundle:nil];
    editView.delegate = self;
    editView.navigationBar.tintColor = [Shared getCommonColor];
    editView.event =  self.detailViewController.event;
    [self.detailViewController presentModalViewController:editView animated:YES];// completion:<#^(void)completion#>];
    [editView release];
     */
    //[editAction ];
}

-(void)loadEventVCForEventEdit:(EKEvent *)curEvent:(id)controller
{
    //EKEventEditViewController *controller = nil;
    @try 
    {
        self._curEditEventNote = curEvent.notes;
        self._curEditEventTitle = curEvent.title;
        self._curEditEventLocation = curEvent.location;
        /*controller = [[EKEventEditViewController alloc] initWithNibName:nil bundle:nil];
         controller.event = curEvent;
         controller.delegate = self;
         controller.navigationBar.tintColor = [UIColor blackColor];*/
        
        //[curEvent.calendar.source refresh];
        //EKEventEditViewController 
        
        EKEventViewController *_controller = [[EKEventViewController alloc] initWithNibName:nil bundle:nil];
                
        _controller.allowsEditing = NO;
		_controller.delegate = controller;
        _controller.event = curEvent;//[self.eventsList objectAtIndex:indexPath.row];
        //self.detailViewController.navigationController.navigationBar.tintColor = [UIColor brownColor];
        //self.detailViewController.
        
        _controller.navigationController.navigationBar.tintColor = [Shared getCommonColor];
        
        UITableView *eventTableView = [[_controller.view subviews]objectAtIndex:0];
        
        eventTableView.backgroundColor = [UIColor viewFlipsideBackgroundColor];
        
        PrayerEvent *prayerEvent = [[PrayerEvent alloc] initWithString:curEvent.eventIdentifier];
        
        if (prayerEvent !=nil)
        {
            UIBarButtonItem *editBtn = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemEdit target:self action:@selector(editPrayerItem:)];
            //UIBarButtonItem *tmpBtn = self.detailViewController.navigationItem.leftBarButtonItem;
            _controller.navigationItem.leftBarButtonItem = editBtn;
            [editBtn release];
            UIView *prayerView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 300, 120)];
            UILabel *lbl = [[UILabel alloc] initWithFrame:CGRectMake(10, 33, 300, 90)];
            lbl.layer.cornerRadius = 10.0f;
            lbl.layer.borderColor = [ [[UIColor alloc] initWithRed:0.5 green:0.5 blue:0.51 alpha:1.0f] CGColor] ;
            lbl.layer.borderWidth = 0.75f;
            lbl.textAlignment = UITextAlignmentCenter;
            lbl.lineBreakMode = UILineBreakModeWordWrap;
            lbl.font = [UIFont fontWithName:@"Helvetica-Bold" size:20.0f];//[UIFont boldSystemFontOfSize:22.0f];
            NSArray *_colors = [PrayerPeriodsViewController getColorsLight:1.0f];
            lbl.backgroundColor = [[PrayerPeriodsViewController getColorsDark:1.0f] objectAtIndex:prayerEvent.prayerIndex];;//[[UIColor alloc] initWithRed:0.1 green:0.1 blue:0.13 alpha:0.5f];//[_colors objectAtIndex:prayerEvent.prayerIndex];//[[UIColor alloc] initWithRed:0.9 green:0.925 blue:0.9 alpha:1.0f];
            lbl.textColor = [_colors objectAtIndex:prayerEvent.prayerIndex];//[[UIColor alloc] initWithRed:0.5 green:0.5 blue:0.51 alpha:1.0f];//[[PrayerPeriodsViewController getColorsDark:1.0f] objectAtIndex:prayerEvent.prayerIndex];//[[UIColor alloc] initWithRed:0.1 green:0.115 blue:0.1 alpha:1.0f];
            
            lbl.numberOfLines = 10;
            //+(NSString *)getPrayerEventString:(int)prayerIndex:(int)beforeOrAfter:(NSDate *)eventDate:(int)duration:(int)buffer
            lbl.text = [Shared getPrayerEventString:prayerEvent.prayerIndex 
                                                   :prayerEvent.beforeOrAfter 
                                                   :curEvent.startDate 
                                                   :prayerEvent.duration 
                                                   :prayerEvent.gapAmount];
            
            //lbl.text = [NSString stringWithFormat:@"%@\n%@", lbl.text, curEvent.eventIdentifier];
            
            UIImage *_iconImg = [UIImage imageNamed:[NSString stringWithFormat:@"icon_0%i.png", prayerEvent.prayerIndex]];
            UIImageView *_iconImgView = [[UIImageView alloc] initWithImage:_iconImg];
            _iconImgView.frame = CGRectMake(0.5 * (prayerView.frame.size.width - 15), 0, 30, 30);
            prayerView.backgroundColor = [UIColor clearColor];
            //[prayerView addSubview:_iconImgView];
            UIView *iconView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 300, 30)];
            
            [Shared addGradient:lbl];
            
            [iconView addSubview:_iconImgView];
            
            [prayerView addSubview:iconView];
            [prayerView addSubview:lbl];
            [lbl release];
            
            eventTableView.tableHeaderView = prayerView;
            //eventTableView.tableFooterView = prayerView;
            
            UISegmentedControl *seq = [[UISegmentedControl alloc] initWithItems:[[NSArray alloc] initWithObjects:@"Prayer Event", @"An Event", nil]];
            seq.selectedSegmentIndex=0;
            seq.frame = CGRectMake(10, 75, 300, 30);
            //seq.segmentedControlStyle = UISegmentedControlStyleBezeled;
            [seq addTarget:self action:@selector(setEventEditMode:) forControlEvents:UIControlEventValueChanged];
            
            UILabel *lbl5 = [[UILabel alloc] initWithFrame:CGRectMake(0, 50, 320, 30)];
            lbl5.textAlignment = UITextAlignmentCenter;
            lbl5.backgroundColor = [UIColor clearColor];
            lbl5.textColor = [UIColor whiteColor];
            lbl5.font = [UIFont fontWithName:@"Helvetica-Bold" size:18.0f];
            lbl5.text = @"Edit as";
            
            UIView *seqview = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 320, 100)];
            [seqview addSubview:seq];
            [seqview addSubview:lbl5];
            
            
            //eventTableView.tableFooterView = seqview;
            
            [_iconImgView release];
            [iconView release];
            [lbl5 release];
            [seqview release];
            [seq release];
            
        }
        else 
        {
            _controller.allowsEditing = YES;
        }
        
        /*if ([controller class] == [MonthViewController class])
        {
            [self presentModalViewController: self.detailViewController animated:YES];//:self.detailViewController animated:YES];
            
        }
        else 
        {
            [self.navigationController pushViewController:self.detailViewController animated:YES];
            
        }*/
        [self.navigationController pushViewController:_controller animated:YES];
        self.detailViewController = _controller;
        
        //[self.detailViewController release];

        /*else {
            UILabel *lbl = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, 320, 200)];
            lbl.text = curEvent.eventIdentifier;
            lbl.numberOfLines = 10;
            eventTableView.tableHeaderView = lbl;
        }*/
        
        
        //self.detailViewController.view.backgroundColor = [UIColor blackColor];
        //BOOL _hasChanges = curEvent.refresh;
        
        //YES;//[curEvent.calendar isSubscribed];
        //self.detailViewController.allowsCalendarPreview = NO;
        // Try something
    }
    @catch (NSException * e) 
    {
        NSLog(@"Problem Accessing EKEVENT: %@", e); 
    }
    @finally 
    {
                // Added to show finally works as well
    }
}

-(void)setEventEditMode:(id)sender
{
    UISegmentedControl *seg = sender;
    
    self.detailViewController.allowsEditing = seg.selectedSegmentIndex==0?NO:YES;
    
}

-(void)prayerEventListViewController:(PrayerEventListViewController *)controller withPrayerEvent:(EKEvent *)event
{
    [self.DataNavigator gotoDate:event.startDate];
    
    [self performSelector:@selector(loadEditEventAfterWait:) withObject:event afterDelay:[event.startDate dateAtStartOfDay]!=[self.prayerDate dateAtStartOfDay]?0.5f:0.0f];
}

-(void)loadEditEventAfterWait:(id)sender
{
    EKEvent *event = sender;
    [self loadEventVCForEventEdit:event:self];
    
}

#pragma mark -
#pragma mark EKEventEditViewDelegate

-(void)didSelectAnEventForEdit:(EKEvent *)curEvent withBtn:(UIButton *)btn
{
    //This is where its edited
    [self loadEventVCForEventEdit:curEvent:self];
    return;
    
    //EKEventEditViewController *controller = nil;
    @try 
    {
        
        /*controller = [[EKEventEditViewController alloc] initWithNibName:nil bundle:nil];
        controller.event = curEvent;
        controller.delegate = self;
        controller.navigationBar.tintColor = [UIColor blackColor];*/
        
        
        //[curEvent.calendar.source refresh];
        self.detailViewController = [[EKEventViewController alloc] initWithNibName:nil bundle:nil];			
        self.detailViewController.event = curEvent;//[self.eventsList objectAtIndex:indexPath.row];
        //self.detailViewController.navigationController.navigationBar.tintColor = [UIColor brownColor];
        //self.detailViewController.
        
        self.detailViewController.navigationController.navigationBar.tintColor = [Shared getCommonColor];
        
        UITableView *eventTableView = [[self.detailViewController.view subviews]objectAtIndex:0];
        eventTableView.backgroundColor = [UIColor viewFlipsideBackgroundColor];
        
        //self.detailViewController.view.backgroundColor = [UIColor blackColor];
        //BOOL _hasChanges = curEvent.refresh;
        
        self.detailViewController.allowsEditing = YES;//YES;//[curEvent.calendar isSubscribed];
        //self.detailViewController.allowsCalendarPreview = NO;
        // Try something
    }
    @catch (NSException * e) 
    {
        NSLog(@"Problem Accessing EKEVENT: %@", e); 
    }
    @finally 
    {
        [self.navigationController pushViewController:self.detailViewController animated:YES];
        // Added to show finally works as well
    }
    

	//	Push detailViewController onto the navigation controller stack
	//	If the underlying event gets deleted, detailViewController will remove itself from
	//	the stack and clear its event property.
	
    //[self presentModalViewController:detailViewController animated:YES];
}

// Called when a button is clicked. The view will be automatically dismissed after this call returns
- (void)actionSheet:(UIActionSheet *)actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex
{
    NSLog(@"ButtonIndex=%i", buttonIndex);
    BOOL oneTimeEvent = actionSheet.tag == TAG_ACTIONSHEET_EVENT_ONEDAY;
    int cancelButtonIndex= oneTimeEvent?1:2;
    
    if (buttonIndex==cancelButtonIndex) return;
    
    [self deletePickedEvent:buttonIndex==0];
    
    
    //[self deletePickedEvent:buttonIndex==1?YES:NO];
    /*if (actionSheet.tag==TAG_ACTIONSHEET_EVENT_ONEDAY)
    {
        [self deletePickedEvent:YES];
    }
    else if (actionSheet.tag==TAG_ACTIONSHEET_EVENT_REPEATABLE)
    {
        if (buttonIndex==1)
        {
            [self deletePickedEvent:YES];
        }
        else if (buttonIndex==2)
        {
            [self deletePickedEvent:NO];
        }
        else 
        {
            
        }
    }
    else 
    {
       
    }
    */
     
}

-(void)deletePickedEvent:(BOOL)thisEvent
{
    NSError *error = nil;
    
    if (self.calEventsVC.defaultCalendar ==  self._syncEvent.calendar) 
    {
        [self.calEventsVC.eventsList removeObject:self._syncEvent];
    }
    [self.calEventsVC.eventStore removeEvent:self._syncEvent span:thisEvent?EKSpanThisEvent:EKSpanFutureEvents error:&error];
    [self.calEventsVC.eventStore refreshSourcesIfNecessary];
    //[self.calTableView reloadData];
    [self.calEventsVC addEventsBlocks:self.prayerDate];
    
    PrayerEvent *prayerEvent = [[PrayerEvent alloc] initWithString:self._syncEvent.eventIdentifier];
    [prayerEvent deletePrayerEvent];
    [prayerEvent release];
    
    [self._syncAddPrayerEventViewController dismissModalViewControllerAnimated:NO];
    [self performSelector:@selector(dismissEventViewViewController:) withObject:nil afterDelay:0.10f];

    
}

-(void)dismissEventViewViewController:(id)sender
{
    EKEventViewController *ekvnt = (EKEventViewController *)self.navigationController.topViewController;
    [ekvnt dismissModalViewControllerAnimated:YES];
}


-(void)deleteCurrentEvent:(AddPrayerEventViewController *)controller
{
    /*EKEventEditViewController *eventVC = [[EKEventEditViewController alloc] initWithNibName:nil bundle:nil];
    eventVC.event = controller.curEvent;
    eventVC.delegate = self;
    eventVC.eventStore = self.calEventsVC.eventStore;
    
    [self eventEditViewController:eventVC didCompleteWithAction:EKEventEditViewActionDeleted];
     */
    
    self._syncEvent = controller.curEvent;
    self._syncAddPrayerEventViewController = controller;    
    
    if (controller.curEvent.hasRecurrenceRules)
    {
        UIActionSheet *actionSheet = [[UIActionSheet alloc] initWithTitle:@"This is a repeating event." 
                                                                 delegate:self
                                                        cancelButtonTitle:@"Cancel" 
                                                   destructiveButtonTitle:nil
                                                        otherButtonTitles:@"Delete This Event Only" , @"Delete All Future Events", nil];
        actionSheet.tag=TAG_ACTIONSHEET_EVENT_REPEATABLE;
        [actionSheet showInView:self.navigationController.view];
        
        
    }
    else 
    {
        UIActionSheet *actionSheet = [[UIActionSheet alloc] initWithTitle:@"" 
                                                                 delegate:self
                                                        cancelButtonTitle:@"Cancel" 
                                                   destructiveButtonTitle:@"Delete Event" 
                                                        otherButtonTitles:nil, nil];
        actionSheet.tag=TAG_ACTIONSHEET_EVENT_ONEDAY;
        [actionSheet showInView:self.navigationController.view];
        // prompt to delete one
        /*UIActionSheet *actionSheet = [[UIActionSheet alloc] 
                                      initWithTitle:_title 
                                      delegate:self 
                                      cancelButtonTitle:@"Cancel" 
                                      destructiveButtonTitle:@"Delete Event" 
                                      otherButtonTitles:nil, nil];
        [actionSheet showInView:self.navigationController.view];*/
        
    }
}

-(void)editAsEvent:(AddPrayerEventViewController *)controller
{
    EKEventEditViewController *editEvent = [[EKEventEditViewController alloc] initWithNibName:nil bundle:nil];
    editEvent.event = controller.curEvent;
    editEvent.editViewDelegate = self;
    editEvent.navigationBar.tintColor = [Shared getCommonColor];
    
    self.detailViewController.event = nil;
    [self.detailViewController release];
    
    [self presentModalViewController:editEvent animated:YES];
    [editEvent release];
}

// Overriding EKEventEditViewDelegate method to update event store according to user actions.
- (void)eventEditViewController:(EKEventEditViewController *)controller 
          didCompleteWithAction:(EKEventEditViewAction)action 
{
	
	NSError *error = nil;
	EKEvent *thisEvent = controller.event;
    controller.navigationBar.tintColor = [UIColor blackColor];
	
	switch (action) 
    {
		case EKEventEditViewActionCanceled:
			// Edit action canceled, do nothing. 
			break;
			
		case EKEventEditViewActionSaved:
			// When user hit "Done" button, save the newly created event to the event store, 
			// and reload table view.
			// If the new event is being added to the default calendar, then update its 
			// eventsList.
			if (self.calEventsVC.defaultCalendar ==  thisEvent.calendar) {
				[self.calEventsVC.eventsList addObject:thisEvent];
			}
			[controller.eventStore saveEvent:controller.event span:EKSpanThisEvent error:&error];
            [controller.eventStore refreshSourcesIfNecessary];
			//[self.calTableView reloadData];
            [self.calEventsVC addEventsBlocks:self.prayerDate];
			break;
			
		case EKEventEditViewActionDeleted:
			// When deleting an event, remove the event from the event store, 
			// and reload table view.
			// If deleting an event from the currenly default calendar, then update its 
			// eventsList.
			if (self.calEventsVC.defaultCalendar ==  thisEvent.calendar) 
            {
				[self.calEventsVC.eventsList removeObject:thisEvent];
			}
			[controller.eventStore removeEvent:thisEvent span:EKSpanThisEvent error:&error];
            [controller.eventStore refreshSourcesIfNecessary];
			//[self.calTableView reloadData];
            [self.calEventsVC addEventsBlocks:self.prayerDate];
			break;
			
		default:
			break;
	}
	// Dismiss the modal view controller
	[controller dismissModalViewControllerAnimated:YES];
	
}


// Set the calendar edited by EKEventEditViewController to our chosen calendar - the default calendar.
- (EKCalendar *)eventEditViewControllerDefaultCalendarForNewEvents:(EKEventEditViewController *)controller 
{
	EKCalendar *calendarForEdit = self.calEventsVC.defaultCalendar;
    controller.navigationBar.tintColor = [Shared getCommonColor];
    //controller.navigationBar.tintColor = [UIColor blackColor];
	return calendarForEdit;
}

- (void)navigationController:(UINavigationController *)navigationController 
      willShowViewController:(UIViewController *)viewController animated:(BOOL)animated {
	// if we are navigating back to the rootViewController, and the detailViewController's event
	// has been deleted -  will title being NULL, then remove the events from the eventsList
	// and reload the table view. This takes care of reloading the table view after adding an event too.
	if (viewController == self && self.detailViewController.event.title == NULL) 
    {
		[self.calEventsVC.eventsList removeObject:self.detailViewController.event];
        
		//[self.caltableView reloadData];
	}
    
    /*if ([viewController isKindOfClass:[UITableViewController class]]) {
        ((UITableViewController *)viewController).tableView.backgroundColor = [UIColor blueColor];
        ((UITableViewController *)viewController).tableView.backgroundView = nil;
    }*/
    
}

- (void)navigationController:(UINavigationController *)navigationController 
       didShowViewController:(UIViewController *)viewController animated:(BOOL)animated
{
    if ([viewController isKindOfClass:[EKEventViewController class]] )
    {
        EKEventViewController *eventViewVC = (EKEventViewController*)viewController;
        UIBarButtonItem *_editbtn = eventViewVC.navigationItem.leftBarButtonItem;
        
        NSLog(@"Edit button %@", _editbtn.title);
    }
    [self.calEventsVC addEventsBlocks:self.prayerDate];
}

/*- (void)actionSheet:(UIActionSheet *)actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex
{
    if (buttonIndex==0)
    {
        UIDatePicker *datePicker = (UIDatePicker *)[actionSheet viewWithTag:101];
        //NSDateFormatter *formatter = [[[NSDateFormatter alloc] init] autorelease];
        //formatter.dateFormat = @"dd MMMM yyyy";
        NSDate *dateToGoTo = datePicker.date;
        
        [self.DataNavigator gotoDate:dateToGoTo];
    }
    else if (buttonIndex==1)
    {
        
    }
}
*/

-(void)updateCalendarList:(NSDate *)curDate
{
    self._activeCalendarListVC.EventList = self.calEventsVC.eventsList;
    self._activeCalendarListVC.curDate = curDate;
    self._activeCalendarListVC.PrayerTimes = self.prayerPeriodVC.pf.prayerTimes;
    
    self._activeCalendarListVC.DateNav.curDate = curDate;
    
    [self._activeCalendarListVC.DateNav updateDateLabels];
    [self._activeCalendarListVC setupEventPrayerList];
}
//[self presentModalViewController:calList animated:NO];



-(void)datePickerGotoDate:(id)sender
{
    //UIView *toRemove = (UIView *)[self.navigationController.view viewWithTag:9821];
    //[toRemove removeFromSuperview];
    //mask.tag = 9821;
    Overlay *oview = ( Overlay *)[self.navigationController.view viewWithTag:TAG_MASKVIEW];
    [oview dismissMe];
    
    
    UIView *dpView = (UIView *)[self.navigationController.view viewWithTag:TAG_DATEPICKERVIEW];;
    UIDatePicker *datePicker = (UIDatePicker *)[dpView viewWithTag:TAG_DATEPICKER];
    //NSDateFormatter *formatter = [[[NSDateFormatter alloc] init] autorelease];
    //formatter.dateFormat = @"dd MMMM yyyy";
    NSDate *dateToGoTo = datePicker.date;
    
    [self.DataNavigator gotoDate:dateToGoTo];
    
    if (_activeCalendarListVC!=nil)
    {
        [self updateCalendarList :dateToGoTo];
    }
    
}

-(void)navigateToTodayOnDatePicker:(id)sender
{
    //UIView *toRemove = (UIView *)[self.navigationController.view viewWithTag:9821];
    //[toRemove removeFromSuperview];
    //mask.tag = 9821;
    UIView *dpView = (UIView *)[self.navigationController.view viewWithTag:TAG_DATEPICKERVIEW];;
    UIDatePicker *datePicker = (UIDatePicker *)[dpView viewWithTag:TAG_DATEPICKER];
    //NSDateFormatter *formatter = [[[NSDateFormatter alloc] init] autorelease];
    //formatter.dateFormat = @"dd MMMM yyyy";
    datePicker.date = [NSDate date];
    [self performSelector:@selector(updateDateInfo:) withObject:datePicker afterDelay:0.1f];
    
    if (self._activeCalendarListVC!=nil)
    {
        [self updateCalendarList :datePicker.date ];
    }
}

-(void)incrementDatePickerByOneWeek
{
    UIView *dpView = (UIView *)[self.navigationController.view viewWithTag:TAG_DATEPICKERVIEW];;
    UIDatePicker *datePicker = (UIDatePicker *)[dpView viewWithTag:TAG_DATEPICKER];
    
    datePicker.date = [[datePicker.date dateAtStartOfDay] addTimeInterval:D_WEEK * 1 ];
    [self performSelector:@selector(updateDateInfo:) withObject:datePicker afterDelay:0.1f];
    if (_activeCalendarListVC!=nil)
    {
        [self updateCalendarList :datePicker.date ];
    }
}

-(void)decrementDatePickerByOneWeek
{
    UIView *dpView = (UIView *)[self.navigationController.view viewWithTag:TAG_DATEPICKERVIEW];;
    UIDatePicker *datePicker = (UIDatePicker *)[dpView viewWithTag:TAG_DATEPICKER];
    
    datePicker.date = [[datePicker.date dateAtStartOfDay] addTimeInterval:D_WEEK * -1 ];
    [self performSelector:@selector(updateDateInfo:) withObject:datePicker afterDelay:0.1f];
    if (_activeCalendarListVC!=nil)
    {
        [self updateCalendarList :datePicker.date ];
    }
}

-(void)gotoDateUsingDatePicker:(NSDate *)toDate
{
    UIView *dpView = (UIView *)[self.navigationController.view viewWithTag:TAG_DATEPICKERVIEW];;
    UIDatePicker *datePicker = (UIDatePicker *)[dpView viewWithTag:TAG_DATEPICKER];
    
    datePicker.date = toDate;
    
    if (_activeCalendarListVC!=nil)
    {
        [self updateCalendarList :datePicker.date ];
    }
}

-(void)dismissMewithOverlayView:(id)oview andViewsToRemove:(id)viewsToRemove
{
    
    //maskView.tag = 1234;
    //NSMutableArray *viewArrays = viewsToRemove;
    //[viewArrays addObject:@"1234"];
    
    NSMutableDictionary *timerInfo = [[NSMutableDictionary alloc] init ];
    [timerInfo setObject:viewsToRemove forKey:@"viewsToRemove"];
    [timerInfo setObject:oview forKey:@"maskView"];
    
    [NSTimer scheduledTimerWithTimeInterval:0.5f 
                                     target:self 
                                   selector:@selector(removeViewsFromView:)
                                   userInfo:timerInfo 
                                    repeats:NO];
    [timerInfo release];
    
    UIView *maskView = oview;
    
    [UIView beginAnimations:@"ShowDPV" context:nil];
    [UIView setAnimationDuration:0.35];
    
    UIColor *clr = maskView.backgroundColor;
    
    maskView.backgroundColor = [clr colorWithAlphaComponent:0.0];
    
    for (NSString *str in viewsToRemove)
    {
        UIView *vieew = [self.navigationController.view viewWithTag:[str intValue]];
        vieew.frame = CGRectMake(0, 660, vieew.frame.size.width, vieew.frame.size.height);
    }
    
    [UIView setAnimationCurve:UIViewAnimationCurveEaseIn];
    [UIView commitAnimations];
    
    [self performSelector:@selector(removeDateLabel) withObject:nil afterDelay:0.0f];
    
   /* [oview removeFromSuperview];
    
    NSMutableArray *views= viewsToRemove;
    
    for (NSString *str in views)
    {
        [[self.navigationController.view viewWithTag:[str intValue]] removeFromSuperview];
    }*/
}

-(void)removeViewsFromView:(id)sender
{
    NSTimer *timer = sender;
    NSMutableDictionary *timerInfo = timer.userInfo;
    NSMutableArray *viewsToRemove = [timerInfo objectForKey:@"viewsToRemove"];
    UIView *viewToUndim  = [timerInfo objectForKey:@"maskView"];
    //NSMutableArray *viewsToRemove = sender;
    //UIView *viewToUndim = [viewsToRemove objectAtIndex:[viewsToRemove count]-1];
    
    [viewToUndim removeFromSuperview];
    
    for (NSString *str in viewsToRemove)
    {
        [[self.navigationController.view viewWithTag:[str intValue]] removeFromSuperview];
    }
    
    
}


-(void)animateRemoveDateLabel
{
    [UIViewController cancelPreviousPerformRequestsWithTarget:self selector:@selector(removeDateLabel) object:nil];
    [self performSelector:@selector(removeDateLabel) withObject:nil afterDelay:2.5f];
    Overlay *dpview = (Overlay *)[self.navigationController.view viewWithTag:TAG_MASKVIEW];
    UILabel *dayOfTheWeek = (UILabel *)[dpview viewWithTag:41223];
    //[dayOfTheWeek removeFromSuperview];
    dayOfTheWeek.alpha = 1.0f;
    [UIView beginAnimations:nil context:nil];
    [UIView setAnimationDuration:2.50];
    
    dayOfTheWeek.alpha = 0.0f;
    
    [UIView setAnimationCurve:UIViewAnimationCurveEaseIn];
    [UIView commitAnimations];
}

-(void)removeDateLabel
{
    Overlay *dpview = (Overlay *)[self.navigationController.view viewWithTag:TAG_MASKVIEW];
    UILabel *dayOfTheWeek = (UILabel *)[dpview viewWithTag:41223];
    
    [dayOfTheWeek removeFromSuperview];
}


-(void)updateDateInfo:(id)sender
{
    UIDatePicker *picker = sender;
    Overlay *dpview = (Overlay *)[self.navigationController.view viewWithTag:TAG_MASKVIEW];//[picker superview];
    NSDate *curDate = [picker.date dateAtStartOfDay];
    
    UILabel *dayOfTheWeek = (UILabel *)[dpview viewWithTag:41223];
    if (dayOfTheWeek==nil)
    {
        dayOfTheWeek = [[UILabel alloc] initWithFrame:CGRectMake(0, 20, 320, 60)];
        dayOfTheWeek.backgroundColor =[UIColor clearColor];
        dayOfTheWeek.numberOfLines=10;
        dayOfTheWeek.textAlignment= UITextAlignmentCenter;
        dayOfTheWeek.textColor = [UIColor brownColor];
        dayOfTheWeek.tag = 41223;
        dayOfTheWeek.font = [UIFont fontWithName:@"Helvetica-Bold" size:20.0f];
        [dpview addSubview:dayOfTheWeek];
        [dayOfTheWeek release];
    }
    dayOfTheWeek.alpha = 1.0f;
    
    int weekday = [curDate weekday]-1;
        
    NSString *str = [NSString stringWithFormat:@" %@ %@\n%@", [[Shared DaysOfTheWeek] objectAtIndex:weekday], [Shared getDateStringMedium:curDate],
                     [Shared getDateLabelHijri:curDate]];
    
    dayOfTheWeek.text = str;
    [self performSelector:@selector(animateRemoveDateLabel) withObject:nil afterDelay:0.5f];
}

-(NSString *)getDayOfTheWeekFromNSDate:(NSDate *)inDate
{
    int weekday = [inDate weekday]-1;
    
    NSString *str = [NSString stringWithFormat:@"%@", [[Shared DaysOfTheWeek] objectAtIndex:weekday]];
    
    return str;
}

-(void)loadGotoView
{
    Overlay *mask = [[Overlay alloc] initWithFrame:self.navigationController.view.frame];
    mask.delegate = self;
    mask.backgroundColor = [[UIColor alloc] initWithRed:0.1f green:0.1f blue:0.1f alpha:0.00f];
    mask.tag = TAG_MASKVIEW;
    mask.viewsToRemove = [[NSMutableArray alloc] initWithObjects:[NSString stringWithFormat:@"%i", TAG_DATEPICKERVIEW], nil];
    
    UILabel *_msg = [[UILabel alloc] initWithFrame:CGRectMake(5, 30, 310, 190)];
    _msg.backgroundColor = [[UIColor alloc] initWithRed:0.1 green:0.1 blue:0.1 alpha:0.1];
    _msg.font = [UIFont fontWithName:@"Helvetica-Bold" size:36.0f];;
    _msg.textAlignment = UITextAlignmentCenter;
    _msg.textColor = [[UIColor alloc] initWithRed:0.12 green:0.11 blue:0.10 alpha:0.0];
    _msg.text = @"Dismiss";
    _msg.numberOfLines = 10;
    _msg.tag = 9213;
    _msg.alpha = 0.0f;
    //_msg.layer.cornerRadius = 5.0f;
    //_msg.layer.borderColor = [[UIColor darkGrayColor] CGColor];
    //_msg.layer.borderWidth = 0.5f;
    
    /*NSArray *colors = [[NSArray alloc] initWithObjects:(id)[[UIColor whiteColor] CGColor], (id)[[UIColor blackColor] CGColor], (id)[[UIColor blackColor] CGColor], nil];
     
     
     [_msg.layer insertSublayer:[CalculationMethod getGradient:mask.frame :colors :0.15 :mask.layer.cornerRadius] atIndex:1];*/
    //_msg.layer.isDoubleSided = YES;
    
    [mask addSubview:_msg];
    mask.caption = _msg;
    [_msg release];
    
    [self.navigationController.view addSubview:mask];
    
    UIView *datePickerView = [[UIView alloc] initWithFrame:CGRectMake(0, 625, 320, 360)];
    datePickerView.tag = TAG_DATEPICKERVIEW;
    
    UIDatePicker *datePicker = [[[UIDatePicker alloc] init] autorelease];
    //actionSheet.delegate = self;
    datePicker.tag = TAG_DATEPICKER;
    datePicker.datePickerMode = UIDatePickerModeDate;
    [datePicker setDate:self.prayerDate]; 
    [datePicker addTarget:self action:@selector(updateDateInfo:) forControlEvents:UIControlEventValueChanged];
    datePicker.frame = CGRectMake(0, 44, 320, 300);
    
    UIToolbar *toolBar = [[UIToolbar alloc] initWithFrame:CGRectMake(0, 0, 320, 44)];
    toolBar.tintColor = [Shared getCommonColor];//[[UIColor alloc] initWithRed:0.1 green:0.15 blue:0.2 alpha:1.0f];
    UIBarButtonItem *btn = [[UIBarButtonItem alloc] initWithTitle:@"Go!" style:UIBarButtonItemStyleBordered target:self action:@selector(datePickerGotoDate:)];
    btn.tintColor = [UIColor brownColor];
    UIBarButtonItem *btn1 = [[UIBarButtonItem alloc] initWithTitle:@"Today" style:UIBarButtonItemStyleBordered target:self action:@selector(navigateToTodayOnDatePicker:)];
    
    UIBarButtonItem *btnAddWeek = [[UIBarButtonItem alloc] initWithTitle:@"+1 Week" style:UIBarButtonItemStyleBordered target:self action:@selector(incrementDatePickerByOneWeek)];
    
    UIBarButtonItem *btnMinusWeek = [[UIBarButtonItem alloc] initWithTitle:@"-1 Week" style:UIBarButtonItemStyleBordered target:self action:@selector(decrementDatePickerByOneWeek)];
    
    
    UIBarButtonItem *space1 = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemFlexibleSpace target:self action:nil];
    
    [toolBar setItems:[[NSArray alloc] initWithObjects:btn1,space1, btnMinusWeek, btnAddWeek, space1, btn, nil]];
    
    [UIView beginAnimations:@"ShowDPV" context:nil];
    [UIView setAnimationDuration:0.25];
    
    mask.caption.textColor = [[UIColor alloc] initWithRed:0.5 green:0.5 blue:0.5 alpha:0.75];
    mask.caption.alpha = 1.0f;
    datePickerView.frame = CGRectMake(0, [Shared getScreenHeight]-300, 320, 360);
    mask.backgroundColor = [[UIColor alloc] initWithRed:0.1f green:0.1f blue:0.1f alpha:0.90f];
    //mask.caption.backgroundColor = [[UIColor alloc] initWithRed:0.15 green:0.15 blue:0.15 alpha:0.5];
    
    [UIView setAnimationCurve:UIViewAnimationCurveEaseOut];
    [UIView commitAnimations];
    
    [datePickerView addSubview:datePicker];
    [datePickerView addSubview:toolBar];
    
    
    [self.navigationController.view addSubview:datePickerView];
    [self performSelector:@selector(updateDateInfo:) withObject:datePicker afterDelay:0.1f];
    
}

-(void)itemSelected:(mnuViewController *)controller withItemIndexSelected:(int)selectedIndex
{
    Overlay *mask = (Overlay *)[self.navigationController.view viewWithTag:TAG_MASKVIEW];
    [mask removeFromSuperview];
    
    UIView *menuView = [self.navigationController.view.superview viewWithTag:192];
    [menuView removeFromSuperview];
    
    switch (selectedIndex) 
    {
        case 0:
        {
            /*if ([self.prayerDate isToday]) return;
            
            NSDate *today = [[NSDate date] dateAtStartOfDay];
            
            [self.DataNavigator gotoDate:today];
             */
            
            NSMutableArray *prayerEvents = [PrayerEvent getAllPrayerEvents] ;
            NSMutableArray *prayerEventString = [[NSMutableArray alloc] init];
            for (PrayerEvent *pe in prayerEvents)
            {
                [prayerEventString addObject:pe];//[Shared getPrayerEventString:pe]];
            }
            
            
            /*ItemSelectViewController *items = [[ItemSelectViewController alloc] initWithNibName:@"ItemSelectViewController" bundle:nil withChoices:prayerEventString andWithMsg:@""];
            [self presentModalViewController:items animated:YES];
            [items release];
             */
            
            PrayerEventListViewController *pevc = [[PrayerEventListViewController alloc] initWithPrayerEventList:prayerEventString];
            pevc.delegate = self;
            //pevc._prayerEventList = prayerEventString;
            [self presentModalViewController:pevc animated:YES];
            [pevc release];
            
            break;
        }
        case 1:
        {
            
            [self loadGotoView];
            
            //return;
            /*
            NSString *_title = @"\n\n\n\n\n\n\n\n\n\n\n\n" ;
            UIActionSheet *actionSheet = [[UIActionSheet alloc] 
                                          initWithTitle:_title 
                                          delegate:self 
                                          cancelButtonTitle:@"Cancel" 
                                          destructiveButtonTitle:nil 
                                          otherButtonTitles:@"Go", nil];
            
            [actionSheet showInView:self.navigationController.view];
            actionSheet.tag=504;
            actionSheet.backgroundColor = [UIColor darkGrayColor];
            UIDatePicker *datePicker = [[[UIDatePicker alloc] init] autorelease];
            //actionSheet.delegate = self;
            datePicker.tag = 101;
            datePicker.datePickerMode = UIDatePickerModeDate;
            [datePicker setDate:self.prayerDate]; 
            
            [actionSheet addSubview:datePicker];
*/
            
            break;
        }
        case 2:
        {
            //[self deleteEventBasedOnTitle];
            /*SettingUpViewController *settingsVC = [[SettingUpViewController alloc] initWithNibName:@"SettingUpViewController" bundle:nil];
            settingsVC.delegate = self;
            [self.navigationController pushViewController:settingsVC
                                                 animated:YES];
            [settingsVC release];*/
            [self GoToToday:nil];
            //[self loadSettingView];
            break;
        }
        case 3:
        {
            HelpAboutViewController *helpAbout = [[HelpAboutViewController alloc] initWithNibName:@"HelpAboutViewController" bundle:nil];
            [self presentModalViewController:helpAbout animated:YES];
            [helpAbout release];
            //[self showMsg:@"Fit your daily prayers in your day to day busy life schedule :)"];
            break;
        }
        default:
            break;
    }
}

-(void)loadSettingView
{
     [self.navigationController.navigationBar setBackgroundImage:nil forBarMetrics:UIBarMetricsDefault];
    
    SettingUpViewController *settingsVC = [[SettingUpViewController alloc] initWithNibName:@"SettingUpViewController" bundle:nil];
    settingsVC.delegate = self;
    [self.navigationController pushViewController:settingsVC
                                         animated:YES];
    [settingsVC release];
    
}

-(void)alertLocation
{
    [self showMsg:[NSString stringWithFormat:@"Current Location\n%@", [self.pf.prayer.location toString]]];
}

-(void)updateLocationToCurrent
{
    WaitingViewController *_waiting = [[WaitingViewController alloc] initWithContainor:self.navigationController.view.superview];
    _waiting.view.frame = CGRectMake((self.view.frame.size.width - _waiting.view.frame.size.width)/2, 220, _waiting.view.frame.size.width, _waiting.view.frame.size.height);
    _waiting.delegate = self;
    
    [_waiting start];
    
    //[_waiting release];
    self.prayerPeriodVC.activeSavedSettings = nil;
    [self.prayerPeriodVC go];
}

-(void)showCurrentLocation:(SettingUpViewController *)settings
{
    [self performSelector:@selector(alertLocation) withObject:nil afterDelay:0.3f];
}

-(void)applySettings:(SettingUpViewController *)settings
{
     //[self.navigationController.navigationBar setBackgroundImage:[UIImage imageNamed:@"topbar.png"] forBarMetrics:UIBarMetricsDefault];
    if (settings.bNeedToRefresh)
    {
        [self refresh];
    }
}

-(void)getCurrentLocation:(SettingUpViewController *)settings
{
    [self performSelector:@selector(updateLocationToCurrent) withObject:nil afterDelay:0.3f];
}

-(void)deleteUnwatedEvents:(SettingUpViewController *)settings
{
    [self performSelector:@selector(deleteEventBasedOnTitle) withObject:nil afterDelay:0.3f];
}

-(void)dismissMenu:(Overlay *)oview
{
    [oview removeFromSuperview];
    UIView *menu = (UIView *)[self.navigationController.view.superview viewWithTag:192];
    [menu removeFromSuperview];
    //UIView *menu = (UIView *)[self.navigationController.view.superview viewWithTag:192];
    /*[self performSelector:@selector(animateMenuAway:) withObject:oview.sender afterDelay:0.5f];
   
    UIBarButtonItem *btn1 =[self.toolbarItems objectAtIndex:0];
    UIButton *btn = (UIButton *)[btn1.customView viewWithTag:5050];
    
    [Shared addGradientToolBar:btn];
    [oview removeFromSuperview];*/
    //[menu removeFromSuperview];
}

-(void)dismissMenuFromAll
{
    Overlay *mask = (Overlay *)[self.navigationController.view.superview viewWithTag:TAG_MASKVIEW_TODAYMENU];
    [mask removeFromSuperview];
    [self dismissMenu:mask];
}

-(void)monthViewInvokedActionMenu:(MonthViewController *)controller
{
    [self GoToToday:nil];
}

-(void)selectedMode:(TodayGotoViewMenuController *)controller:(int)pickedMode
{
    Overlay *mask = (Overlay *)[self.navigationController.view viewWithTag:TAG_MASKVIEW_TODAYMENU];
    [mask removeFromSuperview];
    
    SavedSettings *settings = [Shared getSettings];
    settings._showTodayOrGoto = pickedMode;
    [settings saveSettings];
    
    UIBarButtonItem *btn1 =[self.toolbarItems objectAtIndex:0];
    UIButton *btn = (UIButton *)[btn1.customView viewWithTag:5050];
    
    NSString *str = settings._showTodayOrGoto<=1?@"btnToday.png":@"btnGoto.png";
    //[todayBtn setTitle:str forState:UIControlStateNormal];
    [btn setBackgroundImage:[UIImage imageNamed:str] forState:UIControlStateNormal];
    [Shared addGradientToolBar:btn];

    //[controller.view removeFromSuperview];
    //[controller updateBG];
    [self performSelector:@selector(animateMenuAway:) withObject:controller afterDelay:0.5f];
    
}

-(void)removeMeFromView:(id)sender
{
    TodayGotoViewMenuController *controller = sender;
    [controller.view removeFromSuperview];
    
    UIView *menu = (UIView *)[self.navigationController.view viewWithTag:TAG_MASKVIEW];
    [menu removeFromSuperview];
    
}

-(void)animateMenuAway:(id)sender
{
    TodayGotoViewMenuController *controller = sender;
    
    [self performSelector:@selector(removeMeFromView:) withObject:controller afterDelay:0.5f];
    
    
    controller.view.frame = CGRectMake(0, 
                                       self.view.frame.size.height-controller.view.frame.size.height, 
                                       controller.view.frame.size.width, 
                                       controller.view.frame.size.height);

    
    [self.view addSubview:controller.view];
    
    [UIView beginAnimations:@"ShowDPV" context:nil];
    [UIView setAnimationDuration:0.5];
    
    controller.view.frame = CGRectMake(0, 
                                       750, 
                                       controller.view.frame.size.width, 
                                       controller.view.frame.size.height);
        
    [UIView setAnimationCurve:UIViewAnimationCurveEaseOut];
    [UIView commitAnimations];

}

-(void)GoToToday:(id)sender
{
    NSDate *todie = [[NSDate date] dateAtStartOfDay];
    [self.DataNavigator gotoDate:todie];
    
    if (self._activeCalendarListVC!=nil)
    {
        [self updateCalendarList :todie];
    }
}

-(void)pickToday:(id)sender
{
    //[self removeMeFromView:<#(id)#>
    SavedSettings *settings = [Shared getSettings];
    
    if (settings._showTodayOrGoto<=1)
    {
        [self GoToToday:nil];
    }
    else if (settings._showTodayOrGoto==2)
    {
        [self loadGotoView];
    }
    
}

-(void)showGotoMenu:(id)sender
{
    UIView *menuView = [self.navigationController.view.superview viewWithTag:192];
    
    if (nil==menuView)
    {
        Overlay *mask = [[Overlay alloc] initWithFrame:self.navigationController.view.frame];
        mask.backgroundColor =[UIColor clearColor];// [[UIColor alloc] initWithRed:0.0 green:0.0 blue:0.0 alpha:0.0];
        mask.delegate = self;
        mask.bDissmissMenu = YES;
        mask.tag=TAG_MASKVIEW;
        //mask.viewsToRemove = [[NSMutableArray alloc] initWithObjects:@"192", nil];
        [self.navigationController.view addSubview:mask];
        [mask release];
        
        NSMutableArray *choices = [[[NSMutableArray alloc] initWithObjects:@"Prayer Events", @"Go to ...", @"Today", @"About ...", nil ] autorelease];
        NSMutableArray *choicesIcons = [[[NSMutableArray alloc] initWithObjects:@"IconSalatEvents.png", @"iconGoto.png", @"iconToday.png", @"about.png", nil] autorelease
                                        ];
        
        /*mnuViewController *menu = [[mnuViewController alloc] initWithNibName:@"mnuViewController" bundle:nil withChoices:choices];
         UIImage *img = [UIImage imageNamed:@"coolMenu.png"];
         menu.choicesIcon = choiceColors;
         
         menu.view.frame = CGRectMake(1, 480-34-img.size.height, img.size.width, img.size.height);
         menu.delegate = self;
         menu.view.tag = 192;
         
         menu.view.alpha = 0.0f;
         
         [UIView beginAnimations:@"ShowDPV" context:nil];
         [UIView setAnimationDuration:0.5];
         
         menu.view.alpha = 1.0f;
         
         [UIView setAnimationCurve:UIViewAnimationCurveEaseOut];
         [UIView commitAnimations];
         
         [self.navigationController.view.superview addSubview:menu.view];
         //[menu release];
         [choices release];
         [choiceColors release];
         */
        [mnuViewController invokeAMenu:choices :choicesIcons :self.navigationController.view.superview:self];
    }
    else
    {
        [menuView removeFromSuperview];
    }
    //   [menu release];
    
    
    /*UIImageView *coolMenu =(UIImageView *) [self.navigationController.view.superview viewWithTag:192];
     
     if (coolMenu==nil)
     {
     coolMenu = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"coolMenu.png"]];
     coolMenu.frame = CGRectMake(1, 480-34-coolMenu.image.size.height, coolMenu.image.size.width, coolMenu.image.size.height);
     coolMenu.tag=192;
     // [self.view.superview bringSubviewToFront:coolMenu];
     [self.navigationController.view.superview addSubview:coolMenu];
     [coolMenu release];
     }
     else
     {
     [coolMenu removeFromSuperview];
     
     }*/
    // [self.navigationController.view bringSubviewToFront:coolMenu];
    
    
    /* if ([self.prayerDate isToday]) return;
     
     NSDate *today = [[NSDate date] dateAtStartOfDay];
     
     [self.DataNavigator gotoDate:today];*/
    
    //[coolMenu release];
    //[self navigateToDate:today :NO :0];
    
}



-(void)navigateToDate:(NSDate *)toDate :(BOOL)animate :(int)dir
{
    self.prayerDate = toDate;
    //self.curDate = [[MyDate alloc] initWithDate:newDate ];
    self.calEventsVC.curDate = self.prayerDate;
    calEventsVC.curDate = toDate;
    [self.calEventsVC addEventsBlocks:toDate];
    [self.prayerPeriodVC updateCalcWithDate:self.prayerDate];
    
    [self insertTimePointer];
    
    if (animate)
    {
        CATransition *animation = [CATransition animation];
        animation.type = dir==1?@"pageCurl":@"pageUnCurl";
        //animation.type = kCATransitionMoveIn;//kCATransitionPush;//@"rippleEffect";//kCATransitionReveal//@"oglFlip";//@"rippleEffect";// kCATransitionReveal;//rippleEffect
        //animation.type = @"genieEffect";
        //animation.subtype = dir==1?@"pageCurlUp":@"pageCurlDown";//kCATransitionFromRight:kCATransitionFromLeft;
        animation.subtype = kCATransitionFromRight;
        animation.duration = 0.35f;
        //animation. = UIViewAnimationCurveLinear;
        //self.view.opacity = 1.0f;
        
        [self.calTableView.layer addAnimation:animation forKey:@"transitionViewAnimation"];
        [NSTimer scheduledTimerWithTimeInterval:0.35f 
                                         target:self 
                                       selector:@selector(removeAnimations)
                                       userInfo:nil 
                                        repeats:NO];
    }
    
}

-(void)moveToTheNextDaySwipe
{
    [self.DataNavigator moveNext];
    /*MyDate *myNewDate = [[MyDate alloc] initWithDate:self.prayerDate];
    [myNewDate gotoNextDay];
    
    [self navigateToDate:myNewDate.curDate:YES:1];*/
}

-(void)moveToPreviousSwipe
{
    [self.DataNavigator movePrevious];
    /*
    MyDate *myNewDate = [[MyDate alloc] initWithDate:self.prayerDate];
    [myNewDate gotoPreviousDay];
    
    [self navigateToDate:myNewDate.curDate:YES:0];*/
}

-(void)moveToNextDay:(DateNavigationController *)dvc withNewDate:(NSDate *)newDate
{
    [self navigateToDate:newDate:YES:1];
}
-(void)moveToPrevDay:(DateNavigationController *)dvc withNewDate:(NSDate *)newDate
{
    [self navigateToDate:newDate:YES:0];
}

-(void)removeAnimations
{
    [self.calTableView.layer removeAllAnimations];
}

-(void)insertPrayerTimesPointers
{
    for (UIView *viewToRemove in self.calTableView.subviews)
    {
        if (viewToRemove.tag==100 || viewToRemove.tag==101)
        {
            [viewToRemove removeFromSuperview];
        }
    }
    
    NSMutableArray *ptimes = pf.prayer.times;
    
    for (MyTime *curTime in ptimes)
    {
        UIImageView *imgv = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"prayerPointer.png"]];
        imgv.tag = 100;
        float yLoc = [RootViewController getYLocation:curTime :1.0f];
        imgv.frame = CGRectMake(55, yLoc -(imgv.frame.size.height/2), 260, 20);
        UILabel *lbl = [[UILabel alloc] initWithFrame:CGRectMake(275, imgv.frame.origin.y, 40, 20)];
        lbl.backgroundColor = [UIColor clearColor];
        lbl.text = [curTime toString:NO];
        lbl.textColor = [UIColor blackColor];
        lbl.font = [UIFont fontWithName:@"Verdana" size:12.0f];
        lbl.textAlignment = UITextAlignmentLeft;
        lbl.tag = 101;
        //[imgv addSubview:lbl];
        
        //UIView *poView = [[UIView alloc] initWithFrame:imgv.frame];
        //[poView addSubview:imgv];
        [self.calTableView addSubview:lbl];
        [self.calTableView addSubview:imgv];
        [self.calTableView bringSubviewToFront:lbl];
        //[self.view bringSubviewToFront:poView];
        [imgv release];
        [lbl release];
        //[poView release];
    }
}

-(void)insertTimePointer
{
    [[self.calTableView viewWithTag:88] removeFromSuperview];
    NSDate *now = [NSDate date];
    
    if ([self.prayerDate isToday]==NO) return;
    
    PrayerTimePointer *pointer = [[PrayerTimePointer alloc] initWithNibName:@"PrayerTimePointer" bundle:nil];
    
    MyTime *nowTime= [[MyTime alloc]initWithNSDate:now];
    float yLoc = [RootViewController getYLocation:nowTime :1.0f];
    
    pointer.view.frame = CGRectMake(25, 
                                    yLoc - (pointer.view.frame.size.height/2), 
                                    295, 
                                    pointer.view.frame.size.height);
    pointer.view.tag = 88;
    
    /*UIView *coverView = [self.view viewWithTag:999];
    
    if (coverView==nil)
    {
        coverView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 320, 1440)];
    }
    coverView.userInteractionEnabled = NO;
    coverView.backgroundColor = [UIColor clearColor];
    [coverView addSubview:pointer.view];
    coverView.tag = 999;
    
    [self.navigationController.view addSubview:coverView];
    
    [coverView release];*/
    [self.calTableView addSubview:pointer.view];
    [self.view bringSubviewToFront:pointer.view];

    [pointer release];
    
}

+(float)getYLocation:(MyTime *)curPrayerTime :(float) scale
{
    return (curPrayerTime.hour * 60 * scale) + (curPrayerTime.minute * scale);
}

-(void)tap:(int)dir
{
    if (self._calView.selectedSegmentIndex!=1)
    {
        return;
    }
    NSLog(@"dir = %i", dir);
    if (dir==0)
    {
        NSIndexPath *nextIndexPath = [NSIndexPath indexPathForRow:0 inSection:0];
        [self.calTableView selectRowAtIndexPath:nextIndexPath
                                   animated:YES
                             scrollPosition:UITableViewScrollPositionTop];
    }
    else if (dir==1)
    {
        [self scrollToCurrentHour];
    }

}

-(void)scrollToCurrentHour
{
    NSCalendar *calendar= [[NSCalendar alloc] initWithCalendarIdentifier:NSGregorianCalendar];
    NSCalendarUnit unitFlags = NSYearCalendarUnit | NSMonthCalendarUnit | NSDayCalendarUnit | NSHourCalendarUnit | NSMinuteCalendarUnit | NSSecondCalendarUnit;
    NSDate *date = [NSDate date];//self.prayerDate;//[NSDate date];
    NSDateComponents *dateComponents = [calendar components:unitFlags fromDate:date];
    //
    // Turn the date into Integers
    //NSInteger year = [dateComponents year];
    //NSInteger month = [dateComponents month];
    //NSInteger day = [dateComponents day];
    NSInteger hour = [dateComponents hour];
    _curIndex = hour;
    
    //NSInteger min = [dateComponents minute];
    //NSInteger sec = [dateComponents second];
    NSIndexPath *nextIndexPath = [NSIndexPath indexPathForRow:_curIndex 
                                                    inSection:0];
    
    [self.calTableView selectRowAtIndexPath:nextIndexPath
                                animated:YES
                          scrollPosition:UITableViewScrollPositionTop];
}

-(void)waitStarted:(WaitingViewController *)waiter
{
    self.waitor = waiter;
    
}

-(void)swithToDayView:(id)sender
{
    _prevSelected = 2;
    self._calView.selectedSegmentIndex = 1;
    [self switchView:self._calView];
    
    [self animateDateNavigator:self.DataNavigator];    
}

-(void)swithToListView:(id)sender
{
    _prevSelected = 2;
    self._calView.selectedSegmentIndex = 0;
    [self switchView:self._calView];
    
    [self animateDateNavigator:self._activeCalendarListVC.DateNav];
}

-(void)getDayTableView
{
    
}


-(void)switchView:(id)sender
{
    /*self.imgName = [self.imgName  isEqualToString:@"DayViewHour1.png"]?@"DayViewHour.png":@"DayViewHour1.png";
    //[self loadPrayerView];
    [self.calTableView reloadData];
    [self scrollToCurrentHour];
    [self insertTimePointer];*/
    
    UISegmentedControl *seg = sender;
    
    [self dismissMenuFromAll];
    
    UIView *__view = [self.view viewWithTag:182];
    [__view removeFromSuperview];
    
    
    if (seg.selectedSegmentIndex == 2) // monthview
    {
        NSLog(@"-------------> PrayerDate = %@", self.prayerDate);
        if (self._activeMonthView == nil)
        {
           //self._activeMonthView = [[MonthViewController alloc] initWithNibName:@"MonthViewController" bundle:nil];
            
            self._activeMonthView = [[MonthViewController alloc] initWithNibName:@"MonthViewController" 
                                                                          bundle:nil 
                                                                andWithPrevIndex:_prevSelected 
                                                               andWithActiveDate:self.prayerDate];
        }
        else 
        {
            self._activeMonthView.curDate = self.prayerDate;
        }
        
         
        self._activeMonthView.delegate = self;
        
        //month.modalPresentationStyle = ui
        //month.view.frame = CGRectMake(0, -640, 320, 640);
        
        //[self.navigationController presentModalViewController:self._activeMonthView
        //                                             animated:NO];
        [self.navigationController pushViewController:self._activeMonthView animated:NO];
        
        //[self.navigationController pushViewController:month animated:YES];
        /*[UIView beginAnimations:@"ShowDPV" context:nil];
        [UIView setAnimationDuration:0.5];
        
        self.navigationController.view.frame = CGRectMake(0, -680, 320, self.navigationController.view.frame.size.height);
        //[self.view addSubview:month.view];
        
        [UIView setAnimationCurve:UIViewAnimationCurveEaseOut];
        [UIView commitAnimations];*/
        
        seg.selectedSegmentIndex = 1;
        
    }
    else if (seg.selectedSegmentIndex==0) // list view
    {
        [self.calTableView removeFromSuperview];
        
        if (self._activeCalendarListVC == nil)
        {
           
            self._activeCalendarListVC = [[CalendarListViewController alloc] initWithNibName:@"CalendarListViewController" 
                                                                                           bundle:nil 
                                                                                   andWithCurDate:self.prayerDate 
                                                                                     andEventList:self.calEventsVC.eventsList 
                                                                                andPrayerTimes:self.prayerPeriodVC.pf.prayerTimes];
        }
        else
        {
            NSLog(@"*** self.prayerDate=%@ ***", self.prayerDate);
            [self._activeCalendarListVC.view removeFromSuperview];
            self._activeCalendarListVC.EventList = self.calEventsVC.eventsList;
            self._activeCalendarListVC.curDate = self.prayerDate;
            self._activeCalendarListVC.PrayerTimes = self.prayerPeriodVC.pf.prayerTimes;
        }
        //[self presentModalViewController:calList animated:NO];
        self._activeCalendarListVC.view.tag=182;
        self._activeCalendarListVC.delegate = self;
        self._activeCalendarListVC.DateNav.curDate = self.prayerDate;
        
        [self._activeCalendarListVC.DateNav updateDateLabels];
        [self._activeCalendarListVC setupEventPrayerList];
        [self.view addSubview:self._activeCalendarListVC.view];
        if (_prevSelected==2)
        {
            [self.DataNavigator gotoDate:self._activeMonthView.curDate];
        }
        //[self.DataNavigator gotoDate:self._activeMonthView.curDate];
        //[self addRemoveDateNav : YES];
        //[calList release];
    }
    else                            // day view (current)
    {
        if (_prevSelected==2)
        {
            [self.DataNavigator gotoDate:self._activeMonthView.curDate];
        }
        [self.view addSubview:self.calTableView];
        [self.view sendSubviewToBack:self.calTableView];
        //[self.DataNavigator gotoDate:self._activeMonthView.curDate];
    }
    
    _prevSelected = seg.selectedSegmentIndex;
    
}

-(void)calendarMoveNext:(CalendarListViewController *)controller
{
    [self.DataNavigator moveNext];
    controller.curDate = self.prayerDate;
    controller.EventList = self.calEventsVC.eventsList;
    controller.PrayerTimes = self.prayerPeriodVC.pf.prayerTimes;
    
    [controller setupEventPrayerList];
    
    [controller.TableViewList reloadData];
}
-(void)calendarMovePrev:(CalendarListViewController *)controller
{
    [self.DataNavigator movePrevious];
    controller.curDate = self.prayerDate;
    controller.EventList = self.calEventsVC.eventsList;
    controller.PrayerTimes = self.prayerPeriodVC.pf.prayerTimes;
    
    [controller setupEventPrayerList];
    
    [controller.TableViewList reloadData];
}

-(void)viewIsDismissed
{
    self.navigationController.view.frame = CGRectMake(0,-1 * self.navigationController.view.frame.size.height, 
                                                      320, self.navigationController.view.frame.size.height);
    
    [UIView beginAnimations:@"ShowDPV" context:nil];
    [UIView setAnimationDuration:0.40];
    
    self.navigationController.view.frame = CGRectMake(0, 0, 320, self.navigationController.view.frame.size.height);
    //[self.view addSubview:month.view];
    
    [UIView setAnimationCurve:UIViewAnimationCurveEaseIn];
    [UIView commitAnimations];
}

-(void)animateDateNavigator:(id)sender
{
    DateNavigationController *nav=sender;
    
    nav.view.frame = CGRectMake(0, 
                                               -12, 
                                               320, 
                                               50);;
    
    [UIView beginAnimations:@"ShowDPV" context:nil];
    [UIView setAnimationDuration:0.2];
    
    nav.view.frame = CGRectMake(0, 
                                               0, 
                                               320, 
                                               50);
    //[self.view addSubview:month.view];
    
    [UIView setAnimationCurve:UIViewAnimationCurveEaseIn];
    [UIView commitAnimations];
}

-(void)animateDateNavigator
{
    [self animateDateNavigator :self.DataNavigator];
}

-(void)dayPicked:(NSDate *)datePicked
{
    if (self.calTableView.superview !=self.view)
    {
        [self.view addSubview:self.calTableView];
        [self.view sendSubviewToBack:self.calTableView];
    }
    
    [self.DataNavigator gotoDate:datePicked];
    [self animateDateNavigator];
}


- (void)reverseGeocoder:(MKReverseGeocoder *)geocoder didFindPlacemark:(MKPlacemark *)placemark{}
// There are at least two types of errors:
//   - Errors sent up from the underlying connection (temporary condition)
//   - Result not found errors (permanent condition).  The result not found errors
//     will have the domain MKErrorDomain and the code MKErrorPlacemarkNotFound
- (void)reverseGeocoder:(MKReverseGeocoder *)geocoder didFailWithError:(NSError *)error{}

/*
// this delegate is called when the app successfully finds your current location
- (void)locationManager:(CLLocationManager *)manager didUpdateToLocation:(CLLocation *)newLocation fromLocation:(CLLocation *)oldLocation 
{
    // this creates a MKReverseGeocoder to find a placemark using the found coordinates
    MKReverseGeocoder *geoCoder = [[MKReverseGeocoder alloc] initWithCoordinate:newLocation.coordinate];
    geoCoder.delegate = self;
    [geoCoder start];
}

// this delegate method is called if an error occurs in locating your current location
- (void)locationManager:(CLLocationManager *)manager didFailWithError:(NSError *)error 
{
    NSLog(@"locationManager:%@ didFailWithError:%@", manager, error);
}
// this delegate is called when the reverseGeocoder finds a placemark
- (void)reverseGeocoder:(MKReverseGeocoder *)geocoder didFindPlacemark:(MKPlacemark *)placemark
{
    MKPlacemark * myPlacemark = placemark;
    // with the placemark you can now retrieve the city name
    NSString *city = [myPlacemark.addressDictionary objectForKey:(NSString*) kABPersonAddressCityKey];
    
	NSLog(@"%@",city);
    self.cityName = city;
    [self.locationManager stopUpdatingLocation];
}

// this delegate is called when the reversegeocoder fails to find a placemark
- (void)reverseGeocoder:(MKReverseGeocoder *)geocoder didFailWithError:(NSError *)error
{
    NSLog(@"reverseGeocoder:%@ didFailWithError:%@", geocoder, error);
}
*/

/*
 // Override to allow orientations other than the default portrait orientation.
- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
	// Return YES for supported orientations.
	return (interfaceOrientation == UIInterfaceOrientationPortrait);
}
 */

/*
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    float curHeight = indexPath.row==0 || indexPath.row == 25?0:60;
    return curHeight;
}
*/

// Customize the number of sections in the table view.
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
    return 1;//return [[self.fetchedResultsController sections] count];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return 24;
    /*
    id <NSFetchedResultsSectionInfo> sectionInfo = [[self.fetchedResultsController sections] objectAtIndex:section];
    return [sectionInfo numberOfObjects];*/
}

/*
 TaskCellView *cell = (TaskCellView *)[tableView dequeueReusableCellWithIdentifier:@"TaskCellView"];
 //cell = [[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleValue2 reuseIdentifier:@"TaskCellView"] autorelease];
 
 //self.tableView.rowHeight = cell.bounds.size.height;
 
 if (cell == nil) 
 {
 // Create a temporary UIViewController to instantiate the custom cell.
 UIViewController *temporaryController = [[UIViewController alloc] initWithNibName:@"TaskCellView" bundle:nil];
 // Grab a pointer to the custom cell.
 cell = (TaskCellView *)temporaryController.view;
 self.ownerOriginalColor = cell.btnOwner.backgroundColor;
 
 cell.btnOwner.layer.cornerRadius = 5.0;
 cell.btnOwner.titleLabel.adjustsFontSizeToFitWidth = TRUE;
 
 cell.btnOwner.layer.borderWidth = 1.0f;
 
 // Release the temporary UIViewController.
 [temporaryController release];
 }

 */
// Customize the appearance of table view cells.
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *CellIdentifier = @"Cell";
    
    /*UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    if (cell == nil) 
    {
        cell = [[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:CellIdentifier] autorelease];
    }
     */
    DayViewHourCell *cell = (DayViewHourCell *)[tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    if (nil == cell) 
    {
        UIViewController *tmpVC = [[UIViewController alloc] initWithNibName:@"DayViewHourCell" bundle:nil];
        cell = (DayViewHourCell *)tmpVC.view;
        ///cell.imageView.frame = CGRectMake(0, 10, 320, 40);
        
        UIImage *img = [UIImage imageNamed:self.imgName];
        
        cell.imageView.image =img;
        
        //CGRectMake(0, tableView.rowHeight/2 - 10, 40, 20)  CGRectMake(0, 0, 40, 20)
        UILabel *lbl = [[UILabel alloc] initWithFrame:CGRectMake(4, tableView.rowHeight/2 - 10, 40, 20)];
        lbl.font = [UIFont fontWithName:@"Helvetica-Bold" size:12.0f];///[UIFont fontWithName:@"TrebuchetMS-Bold" size:13.0f];
        lbl.textAlignment = UITextAlignmentCenter;
        lbl.backgroundColor = [UIColor clearColor];
        lbl.textColor = [UIColor blackColor];
        cell.hourLabel = lbl;
        
        [cell addSubview:cell.hourLabel];
        [lbl release];
        //cell.hourLabel.textColor = [UIColor blackColor];
        //cell.hourLabel.text = @"ABC";
        /*UIButton *btn = [[UIButton alloc] initWithFrame:CGRectMake(250, 0, 70, 60)];
        [btn setBackgroundColor:[UIColor lightGrayColor]];
        btn.layer.borderWidth = 0.5f;
        btn.layer.borderColor = [[UIColor clearColor] CGColor];
        
        cell.startPrayerBtn = btn;
        [cell addSubview:cell.startPrayerBtn];
        
        cell.EndPrayerBtn = btn;
        [cell addSubview:cell.EndPrayerBtn];
        
        [btn release];
         */
        
        [tmpVC release];
        
       // [cell.startPrayerBtn setHidden:YES];
       // [cell.EndPrayerBtn setHidden:YES];
    }

    // Configure the cell.
    [self configureCell:cell atIndexPath:indexPath];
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

-(void)saveCurrentSettings
{
    if (self.pf!=nil)
    {
        if (self.curSavedSettings==nil)
        {
            self.curSavedSettings = [[SavedSettings alloc] init];
        }
        self.curSavedSettings._cityName = self.pf.sCity;
        self.curSavedSettings._country = self.pf.sCountry;
        self.curSavedSettings._longituade = self.pf._longitude;
        self.curSavedSettings._latitude = self.pf._latitude;
        self.curSavedSettings._mathhab = self.pf.prayer.mathhab;
        self.curSavedSettings._calculationMethod = self.pf.prayer.calcMethod;
        
        self.curSavedSettings._lastDate = self.pf.curDate;
        
        [self.curSavedSettings saveSettings];
    }
}

-(void)prayerPeriodsAreReady:(PrayerPeriodsViewController *)prayerPeriod
{
    /*UIActivityIndicatorView *_waiting = (UIActivityIndicatorView *)[self.navigationController.navigationBar viewWithTag:911];
    [_waiting stopAnimating];
    [_waiting removeFromSuperview];
    
    UILabel *_lbl = (UILabel *)[self.navigationController.navigationBar viewWithTag:912];
    [_lbl removeFromSuperview];*/
    self.pf = prayerPeriod.pf;
    
    [self saveCurrentSettings];
    
    NSLog(@"Saved settings %@", [self.curSavedSettings toString]);
    
    [self.waitor.view removeFromSuperview];
    [self showHidePrayerOverlay:YES];
    NSLog(@"prayerPeriodsAreReady callback is done");
    [self insertTimePointer];
    [self insertPrayerTimesPointers];
    [Shared setActivePrayerFactory:self.pf];
}

-(void)prayerPeriodsIsUpdated:(PrayerPeriodsViewController *)prayerPeriod
{
    self.pf = prayerPeriod.pf;
    
    [self insertTimePointer];
    [self insertPrayerTimesPointers];
}

-(void)showHidePrayerOverlay:(BOOL)show
{
    if (!show)
    {
        [self.prayerPeriodVC.view removeFromSuperview];
    }
    else
    {
        /*[NSTimer scheduledTimerWithTimeInterval:0.75f 
                                         target:self 
                                       selector:@selector(shakeViewByGap)
                                       userInfo:nil 
                                        repeats:NO];*/
        
        
        
        //self.prayerPeriodVC.view.frame = CGRectMake(45, 0, self.prayerPeriodVC.view.frame.size.width, self.prayerPeriodVC.view.frame.size.height);
        self.prayerPeriodVC.view.alpha = 0.1f;
        [self.calTableView addSubview:self.prayerPeriodVC.view];
        [self.calTableView bringSubviewToFront:self.prayerPeriodVC.view];
        
        [UIView beginAnimations:@"ShowPrayer" context:nil];
        [UIView setAnimationDuration:0.75];
        
        self.prayerPeriodVC.view.alpha = 1.0f;
        
        [UIView setAnimationCurve:UIViewAnimationCurveEaseOut];
        [UIView commitAnimations];
        
        
    }
}

-(void)shakeViewByGap
{
    [UIView beginAnimations:@"ShowPrayer" context:nil];
    [UIView setAnimationDuration:0.15];
    
    self.prayerPeriodVC.view.frame = CGRectMake(41, 0, self.prayerPeriodVC.view.frame.size.width, self.prayerPeriodVC.view.frame.size.height);
    
    [UIView setAnimationCurve:UIViewAnimationCurveEaseOut];
    [UIView commitAnimations];
}

-(void)prayerIsCalculated:(PrayerFactory *)prayerFactory
{
    //self.prayerTimesHourByHour = self.pf.prayer.timesDayView;
    //[self.tableView reloadData];
    
}

-(void) tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath
{
    //NSLog(@"current row: %i", [indexPath row]);
    if([indexPath row] == 22)
    {
        //[self insertTimePointer];
        //end of loading
        //for example [activityIndicator stopAnimating];
    }
}


- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath
{
    if (editingStyle == UITableViewCellEditingStyleDelete)
    {
        // Delete the managed object for the given index path
        NSManagedObjectContext *context = [self.fetchedResultsController managedObjectContext];
        [context deleteObject:[self.fetchedResultsController objectAtIndexPath:indexPath]];
        
        // Save the context.
        NSError *error = nil;
        if (![context save:&error])
        {
            /*
             Replace this implementation with code to handle the error appropriately.
             
             abort() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development. If it is not possible to recover from the error, display an alert panel that instructs the user to quit the application by pressing the Home button.
             */
            NSLog(@"Unresolved error %@, %@", error, [error userInfo]);
            abort();
        }
    }   
}

- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath
{
    return NO;
}

- (BOOL)tableView:(UITableView *)tableView canMoveRowAtIndexPath:(NSIndexPath *)indexPath
{
    // The table view should not be re-orderable.
    return NO;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    /*
    <#DetailViewController#> *detailViewController = [[<#DetailViewController#> alloc] initWithNibName:@"<#Nib name#>" bundle:nil];
    // ...
    // Pass the selected object to the new view controller.
    [self.navigationController pushViewController:detailViewController animated:YES];
    [detailViewController release];
	*/
    
   //[self addRemoveDateNav:NO];
    
    //[self loadPrayerView];
}

- (void)didReceiveMemoryWarning
{
    // Releases the view if it doesn't have a superview.
    [super didReceiveMemoryWarning];
    
    // Relinquish ownership any cached data, images, etc that aren't in use.
}


- (void)configureCell:(DayViewHourCell *)cell atIndexPath:(NSIndexPath *)indexPath
{
    /*
    NSManagedObject *managedObject = [self.fetchedResultsController objectAtIndexPath:indexPath];
    cell.textLabel.text = [[managedObject valueForKey:@"info"] description];
    cell.textLabel.font = [UIFont fontWithName:@"Arial" size:18.0f];
    cell.textLabel.numberOfLines = 10;
    */
   // cell.textLabel.textAlignment = UITextAlignmentRight;
    //cell.hourLabel.font = [UIFont fontWithName:@"Arial" size:12.0f];
    
    if ([Shared isSplashMode])
    {
        cell.hourLabel.text = @"";
        return;
    }
    
    if (indexPath.row ==0)
    {
        cell.hourLabel.text = @"12 AM";
    }
    else if (indexPath.row <=11)
    {
        cell.hourLabel.text = [NSString stringWithFormat:@"%i AM", indexPath.row];
    }
    else if (indexPath.row==12)
    {
        cell.hourLabel.text = @"Noon";
    }
    else
    {
        cell.hourLabel.text = [NSString stringWithFormat:@"%i PM", indexPath.row-12];
    }
    
    
    if (indexPath.row==_curIndex)
    {
        /*cell.imageView.backgroundColor = [[UIColor alloc] initWithRed:0.25 
                                                                green:0.75 
                                                                 blue:0.50 
                                                                alpha:0.05];*/
    }
    else if (indexPath.row % 2)
    {
        cell.imageView.backgroundColor = [[UIColor alloc] initWithRed:0.98 
                                                                green:0.98 
                                                                 blue:0.98 
                                                                alpha:1.0];
    }
    else
    {
        //cell.imageView.backgroundColor = [UIColor whiteColor];
        cell.imageView.backgroundColor = [[UIColor alloc] initWithRed:1.0 
                                                                green:1.0 
                                                                 blue:1.0 
                                                                alpha:1.0];
        //cell.backgroundColor = [UIColor blackColor];
    }
    cell.selectionStyle = UITableViewCellEditingStyleNone; //UITableViewCellSelectionStyleGray;
    
    /*
    
    if (indexPath.row==0 || indexPath.row % 2==0)
    {
        if (indexPath.row==0)
        {
            cell.hourLabel.text = @"12 AM";
        }
        else if (indexPath.row >0 && indexPath.row<24)
        {
            cell.hourLabel.text = [NSString stringWithFormat:@"%i AM", indexPath.row/2, indexPath.row];
        }
        else if (indexPath.row ==24)
        {
            cell.hourLabel.text = @"12 PM";
        }
        else
        {
            cell.hourLabel.text = [NSString stringWithFormat:@"%i PM", (indexPath.row/2) - 12, indexPath.row];
        }
    }
    else
    {
        cell.hourLabel.text = @"";//[NSString stringWithFormat:@"%i", indexPath.row];
    }
     
    //NSLog(@"***** INDEXPATH ROW = %i", indexPath.row);
    
    
    if (self.prayerTimesHourByHour!=nil)
    {
        NSString *curPrayerHour = [self.prayerTimesHourByHour objectAtIndex:indexPath.row];
        
        NSArray *prayerParts = [curPrayerHour componentsSeparatedByString:@"::"];
        
        int hourPart = [[prayerParts objectAtIndex:0] intValue];
        int minPart = [[prayerParts objectAtIndex:1] intValue];
        int prayerIndexPart = [[prayerParts objectAtIndex:2] intValue];
        
        _prayerPeriod = prayerIndexPart!=-1;// && minPart!=-1) || prayerIndexPart<6;
        
        NSLog(@"hour=%i min=%i prayerIndex=%i ROWINDEX=%i", hourPart, minPart, prayerIndexPart, indexPath.row);
        
        if (_prayerPeriod)
        {
            if (prayerIndexPart>0)
            {
                self.prevPrayerColor = self.curPrayerColor;
            }
            else
            {
                self.prevPrayerColor =[self.prayerColors objectAtIndex:0];
                
            }
            self.curPrayerColor = [self.prayerColors objectAtIndex:prayerIndexPart];
            
            if (minPart==-1)
            {
                [cell.startPrayerBtn setHidden:YES];
                [cell.EndPrayerBtn setHidden:NO];
                cell.EndPrayerBtn.frame = CGRectMake(cell.EndPrayerBtn.frame.origin.x, 0, cell.EndPrayerBtn.frame.size.width, 60);
                [cell.EndPrayerBtn setBackgroundColor:self.curPrayerColor ];
            }
            else
            {
                self.curPrayerColor = [self.prayerColors objectAtIndex:prayerIndexPart];
                
                [cell.startPrayerBtn setHidden:NO];
                [cell.EndPrayerBtn setHidden:NO];
                cell.startPrayerBtn.frame = CGRectMake(cell.startPrayerBtn.frame.origin.x, 0, cell.startPrayerBtn.frame.size.width, minPart);
                cell.EndPrayerBtn.frame = CGRectMake(cell.EndPrayerBtn.frame.origin.x, minPart, cell.EndPrayerBtn.frame.size.width, 60-minPart);
                [cell.startPrayerBtn setBackgroundColor:self.prevPrayerColor];
                [cell.EndPrayerBtn setBackgroundColor:self.curPrayerColor];
            }
            
        }
        else
        {
            [cell.startPrayerBtn setHidden:YES];
            [cell.EndPrayerBtn setHidden:YES];
        }
        
        /*if ((0==prayerIndexPart || 2==prayerIndexPart || 6==prayerIndexPart) && minPart==0)
        {
            [cell.startPrayerBtn setHidden:YES];
            [cell.EndPrayerBtn setHidden:YES];
        }
        else
        {
            if (minPart==0)
            {
                [cell.startPrayerBtn setHidden:YES];
                [cell.EndPrayerBtn setHidden:NO];
                cell.EndPrayerBtn.frame = CGRectMake(cell.EndPrayerBtn.frame.origin.x, 0, cell.EndPrayerBtn.frame.size.width, 60);
                [cell.EndPrayerBtn setBackgroundColor:[self.prayerColors objectAtIndex:prayerIndexPart]];
            }
            else
            {
                [cell.startPrayerBtn setHidden:NO];
                [cell.EndPrayerBtn setHidden:NO];
                cell.startPrayerBtn.frame = CGRectMake(cell.startPrayerBtn.frame.origin.x, 0, cell.startPrayerBtn.frame.size.width, minPart);
                cell.EndPrayerBtn.frame = CGRectMake(cell.EndPrayerBtn.frame.origin.x, minPart, cell.EndPrayerBtn.frame.size.width, 60-minPart);
                [cell.startPrayerBtn setBackgroundColor:[self.prayerColors objectAtIndex:prayerIndexPart-1]];
                [cell.EndPrayerBtn setBackgroundColor:[self.prayerColors objectAtIndex:prayerIndexPart]];
            }
            
        }
    }
    */
}

-(void)dismissPrayerView:(Overlay *)oview
{
    [oview removeFromSuperview];
    [[self.navigationController.view viewWithTag:1223] removeFromSuperview];
}

-(void)loadPrayerView
{
    PrayerTimeViewController *pvc = nil;
  
    if ([self.navigationController.visibleViewController class] == [PrayerTimeViewController class])
    {
        pvc = (PrayerTimeViewController *)self.navigationController.visibleViewController;
    }
    else
    {
    
        pvc = [[PrayerTimeViewController alloc] initWithNibName:@"PrayerTimeViewController" 
                                                                               bundle:nil];
    }
    
    pvc.prayerTimes = self.prayerPeriodVC.prayerTimes;
    
    //[self.navigationController pushViewController:pvc animated:YES];
    
    pvc.view.frame = CGRectMake(10,
                                [Shared getScreenHeight]-pvc.view.frame.size.height-35,
                                pvc.view.frame.size.width,
                                pvc.view.frame.size.height);
    pvc.view.tag= 1223;
    
    pvc.view.layer.masksToBounds = NO;
    //pvc.view.layer.borderWidth = 1.0f;
    
    pvc.view.layer.shadowColor = [UIColor blackColor].CGColor;
    pvc.view.layer.shadowOpacity = 0.5;
    pvc.view.layer.shadowRadius = 8;
    pvc.view.layer.shadowOffset = CGSizeMake(8.0f, 8.0f);

    
    pvc.view.backgroundColor = [UIColor clearColor];//[[UIColor alloc] initWithRed:0.1 green:0.1 blue:0.1 alpha:0.90];
    
    //pvc.view.backgroundColor = [UIColor clearColor];
    pvc.prayerTable.backgroundColor = [UIColor clearColor];//[[UIColor alloc] initWithRed:0.2 green:0.2 blue:0.2 alpha:0.50];
    //[pvc.prayerTable reloadData];
        //[mask release];
    
    [self.navigationController.view addSubview:pvc.view];
    
    /*Overlay *mask = [[Overlay alloc] initWithFrame:self.navigationController.view.frame];
    mask.backgroundColor =[UIColor clearColor];// [[UIColor alloc] initWithRed:0.0 green:0.0 blue:0.0 alpha:0.0];
    mask.delegate = self;
    mask.bDissmissMenu = NO;
    mask.bDissmissPrayerView = YES;
    mask.tag=TAG_MASKVIEW;
    //mask.viewsToRemove = [[NSMutableArray alloc] initWithObjects:@"192", nil];
    [self.navigationController.view addSubview:mask];
    
    [mask release];
     */
    Overlay *_mask = [self showOverlay];
    _mask.tag = TAG_MASKVIEW;
    _mask.bDissmissPrayerView = YES;
    [self.navigationController.view addSubview:_mask];
    //[_mask release];
    //[pvc release];
    
}

-(Overlay *)showOverlay
{
    Overlay *mask = [[[Overlay alloc] initWithFrame:self.navigationController.view.frame] autorelease];
    //mask.backgroundColor =[UIColor clearColor];// [[UIColor alloc] initWithRed:0.0 green:0.0 blue:0.0 alpha:0.0];
    mask.delegate = self;
    mask.bDissmissMenu = NO;
    //mask.bDissmissPrayerView = YES;
    mask.tag=TAG_MASKVIEW;
    //mask.viewsToRemove = [[NSMutableArray alloc] initWithObjects:@"192", nil];
    //[self.navigationController.view addSubview:mask];
    
    return  mask;
}

- (void)insertNewObject
{
    [self addRemoveDateNav:NO];
    CalViewController *calViewC = [[CalViewController alloc] initWithNibName:@"CalViewController" bundle:nil];
    [self.navigationController pushViewController:calViewC animated:YES];
    [calViewC release];
    //[self loadPrayerView];
        //[self presentModalViewController:pvc animated:YES];
    //[pvc release];
    
    return;
    /*[self.locationManager startUpdatingLocation];
    MyDate *curDate = [[MyDate alloc] initWithDay:20 andWithMonth:9 andWithYear:2011];
    
    float timezoneValue;
    
    [NSTimeZone resetSystemTimeZone];
    timezoneValue = ((float)[[NSTimeZone systemTimeZone] secondsFromGMT])/3600;
    
    Location *loc = [[Location alloc] initName:self.cityName 
                                  WithLatitude:self.locationManager.location.coordinate.latitude 
                                  andLongitude:self.locationManager.location.coordinate.longitude 
                                   andtimeZone:timezoneValue 
                                     andHeight:self.locationManager.location.altitude];
    
    
    NSMutableArray *cms = [CalculationMethod getCalculationMethods];
    
    Calculation *calc = [[Calculation alloc] initWithLocation:loc 
                                     andWithCalculationMethod:[cms objectAtIndex:1] 
                                                andWithMadhab:1
                                                andWithMyDate:curDate 
                                        andWithDaylightSaving:NO];
    
    NSLog(@"%@",[calc toString]);
    */
    
    
    // Create a new instance of the entity managed by the fetched results controller.
    NSManagedObjectContext *context = [self.fetchedResultsController managedObjectContext];
    NSEntityDescription *entity = [[self.fetchedResultsController fetchRequest] entity];
    NSManagedObject *newManagedObject = [NSEntityDescription insertNewObjectForEntityForName:[entity name] inManagedObjectContext:context];
    //NSLog(@"Prayer times = %@", timesstr);
    // If appropriate, configure the new managed object.
    // Normally you should use accessor methods, but using KVC here avoids the need to add a custom class to the template.
    //[newManagedObject setValue:[calc toString] forKey:@"info"];
    //[newManagedObject setValue:timesstr forKey:@"timeStamp"];
    
    // Save the context.
    NSError *error = nil;
    if (![context save:&error])
    {
        /*
         Replace this implementation with code to handle the error appropriately.
         
         abort() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development. If it is not possible to recover from the error, display an alert panel that instructs the user to quit the application by pressing the Home button.
         */
        NSLog(@"Unresolved error %@, %@", error, [error userInfo]);
        abort();
    }
}

#pragma mark - Fetched results controller

- (NSFetchedResultsController *)fetchedResultsController
{
    if (__fetchedResultsController != nil)
    {
        return __fetchedResultsController;
    }
    
    /*
     Set up the fetched results controller.
    */
    // Create the fetch request for the entity.
    NSFetchRequest *fetchRequest = [[NSFetchRequest alloc] init];
    // Edit the entity name as appropriate.
    NSEntityDescription *entity = [NSEntityDescription entityForName:@"Event" inManagedObjectContext:self.managedObjectContext];
    [fetchRequest setEntity:entity];
    
    // Set the batch size to a suitable number.
    [fetchRequest setFetchBatchSize:20];
    
    // Edit the sort key as appropriate.
    NSSortDescriptor *sortDescriptor = [[NSSortDescriptor alloc] initWithKey:@"info" ascending:NO];
    NSArray *sortDescriptors = [[NSArray alloc] initWithObjects:sortDescriptor, nil];
    
    [fetchRequest setSortDescriptors:sortDescriptors];
    
    // Edit the section name key path and cache name if appropriate.
    // nil for section name key path means "no sections".
    NSFetchedResultsController *aFetchedResultsController = [[NSFetchedResultsController alloc] initWithFetchRequest:fetchRequest managedObjectContext:self.managedObjectContext sectionNameKeyPath:nil cacheName:@"Root"];
    aFetchedResultsController.delegate = self;
    self.fetchedResultsController = aFetchedResultsController;
    
    [aFetchedResultsController release];
    [fetchRequest release];
    [sortDescriptor release];
    [sortDescriptors release];

	NSError *error = nil;
	if (![self.fetchedResultsController performFetch:&error])
        {
	    /*
	     Replace this implementation with code to handle the error appropriately.

	     abort() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development. If it is not possible to recover from the error, display an alert panel that instructs the user to quit the application by pressing the Home button.
	     */
	    NSLog(@"Unresolved error %@, %@", error, [error userInfo]);
	    abort();
	}
    
    return __fetchedResultsController;
}    

#pragma mark - Fetched results controller delegate

- (void)controllerWillChangeContent:(NSFetchedResultsController *)controller
{
    [self.calTableView beginUpdates];
}

- (void)controller:(NSFetchedResultsController *)controller didChangeSection:(id <NSFetchedResultsSectionInfo>)sectionInfo
           atIndex:(NSUInteger)sectionIndex forChangeType:(NSFetchedResultsChangeType)type
{
    switch(type)
    {
        case NSFetchedResultsChangeInsert:
            [self.calTableView insertSections:[NSIndexSet indexSetWithIndex:sectionIndex] withRowAnimation:UITableViewRowAnimationFade];
            break;
            
        case NSFetchedResultsChangeDelete:
            [self.calTableView deleteSections:[NSIndexSet indexSetWithIndex:sectionIndex] withRowAnimation:UITableViewRowAnimationFade];
            break;
    }
}

- (void)controller:(NSFetchedResultsController *)controller didChangeObject:(id)anObject
       atIndexPath:(NSIndexPath *)indexPath forChangeType:(NSFetchedResultsChangeType)type
      newIndexPath:(NSIndexPath *)newIndexPath
{
    UITableView *tableView = self.calTableView;
    
    switch(type)
    {
            
        case NSFetchedResultsChangeInsert:
            [tableView insertRowsAtIndexPaths:[NSArray arrayWithObject:newIndexPath] withRowAnimation:UITableViewRowAnimationFade];
            break;
            
        case NSFetchedResultsChangeDelete:
            [tableView deleteRowsAtIndexPaths:[NSArray arrayWithObject:indexPath] withRowAnimation:UITableViewRowAnimationFade];
            break;
            
        case NSFetchedResultsChangeUpdate:
            [self configureCell:(DayViewHourCell *)[tableView cellForRowAtIndexPath:indexPath] atIndexPath:indexPath];
            break;
            
        case NSFetchedResultsChangeMove:
            [tableView deleteRowsAtIndexPaths:[NSArray arrayWithObject:indexPath] withRowAnimation:UITableViewRowAnimationFade];
            [tableView insertRowsAtIndexPaths:[NSArray arrayWithObject:newIndexPath]withRowAnimation:UITableViewRowAnimationFade];
            break;
    }
}

- (void)controllerDidChangeContent:(NSFetchedResultsController *)controller
{
    [self.calTableView endUpdates];
}

/*
// Implementing the above methods to update the table view in response to individual changes may have performance implications if a large number of changes are made simultaneously. If this proves to be an issue, you can instead just implement controllerDidChangeContent: which notifies the delegate that all section and object changes have been processed. 
 
 - (void)controllerDidChangeContent:(NSFetchedResultsController *)controller
{
    // In the simplest, most efficient, case, reload the table view.
    [self.tableView reloadData];
}
 */

@end
