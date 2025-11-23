//
//  CalendarListViewController.m
//  Guided Cal
//
//  Created by Issam Qadan on 2/1/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import "CalendarListViewController.h"
#import "MyTime.h"
#import "PrayerPeriodsViewController.h"
#import "Shared.h"
#import "RootViewController.h"

static int CELL_HEADER_HEIGHT = 22.0f;


@implementation CalendarListViewController
@synthesize TableViewList, EventList, PrayerTimes, curDate;
@synthesize _curSelectedEventIndexPath, _txtColor, _colors, eventStore, eventPrayerList, prayerSections, eventListNight, eventListFajr, eventListShuruq, eventListThuhr, eventListAsr, eventListMaghrib, eventListIsha, delegate, DateNav, pageNextNagigationRecognizer, pagePrevNagigationRecognizer;

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) 
    {
        // Custom initialization
    }
    return self;
}



- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil andWithCurDate:(NSDate *)inDate andEventList:(NSArray *)events andPrayerTimes:(NSMutableArray *)prayerTimes;
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) 
    {
        self.prayerSections = [[Shared getPrayerLabels] componentsSeparatedByString:@","];//[[NSArray alloc] initWithObjects:@"", @"Fajr", @"Shoruq", @"Thuhr", @"Asr", @"Maghrib", @"Isha", nil];
        self.curDate = inDate;
        //self.EventList = //[CalendarPeriodsViewController getEventsForADay:self.curDate];
        
        self.eventStore = [Shared getEventStore];//[[EKEventStore alloc] init];
        
        self.EventList = events;
        NSLog(@"event count=%i", [self.EventList count]);
        
        self.PrayerTimes = prayerTimes;
        
        self._colors = [PrayerPeriodsViewController getColors:0.65f];
        self._txtColor = [PrayerPeriodsViewController getColors:1.0f];
        
        self.eventPrayerList = [[NSMutableArray alloc] init];
        
        //[self setupEventPrayerList];
        
                // Custom initialization
    }
    return self;
}

-(void)setupEventPrayerList
{
    [self.eventPrayerList removeAllObjects];
    self.eventListNight = [self getEventsAfterPrayer:-1];
    
    [self.eventPrayerList addObject:self.eventListNight];
    
    for (int i= 0; i<[self.PrayerTimes count]-1;i++)
    {
        [self.eventPrayerList addObject:[self getEventsAfterPrayer:i]];
    }
    
    [self.TableViewList reloadData];
}

- (void)didReceiveMemoryWarning
{
    // Releases the view if it doesn't have a superview.
    [super didReceiveMemoryWarning];
    
    // Release any cached data, images, etc that aren't in use.
}


//prayerIndex = -1 ya3ni midnight
-(NSArray *)getEventsAfterPrayer:(int)prayerIndex
{
    MyTime *startPrayerTime = nil;
    MyTime *endPrayerTime = nil;
    
    
    if (prayerIndex == -1) // before fajr from midnight to fajr
    {
        startPrayerTime = nil;//[[MyTime alloc] initWithHour:0 andWithMinutes:0 andWithSeconds:0];
        endPrayerTime = [self.PrayerTimes objectAtIndex:0];
    }
    else
    {
        startPrayerTime = [self.PrayerTimes objectAtIndex:prayerIndex];
        
        if (prayerIndex==[self.PrayerTimes count]-2) // isha to midnight
        {
            endPrayerTime = nil;//[[MyTime alloc] initWithHour:23 andWithMinutes:59 andWithSeconds:59];
        }
        else // the rest
        {
            endPrayerTime = [self.PrayerTimes objectAtIndex:prayerIndex+1];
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
    NSArray *curEventList = [self.EventList filteredArrayUsingPredicate:predicate];
    
    
    
    return curEventList;
}

-(IBAction)pressDone:(id)sender
{
    [self dismissModalViewControllerAnimated:NO];
}


#pragma mark - View lifecycle

- (void)viewDidLoad
{
    [super viewDidLoad];
    [self insertDN];
    self.TableViewList.separatorColor = [[UIColor alloc] initWithRed:0.95 green:0.95 blue:0.95 alpha:1.0f];
    //RootViewController *rvc= [Shared getRootViewController];//.view.window.frame.size.height;
    
    float height = [Shared getScreenHeight]-(50+44+44+20);
    NSLog(@"***** height=%1.2f", height);
    NSLog(@"***** window height=%1.2f", [Shared getScreenHeight]);
    
    self.TableViewList.frame = CGRectMake(0, 50, 320, height);
    //[Shared getRootViewController]
    //UISwipeGestureRecognizer *pageNextNagigationRecognizer
    
    NSLog(@"TableViewList getstureRecognizers count = %i", [self.TableViewList gestureRecognizers].count);
    
    if (self.pageNextNagigationRecognizer==nil && [self.TableViewList gestureRecognizers].count==TV_INI_GESTURES_COUNT)
	{
		UISwipeGestureRecognizer *nrecognizer = [[UISwipeGestureRecognizer alloc] initWithTarget:self 
                                                                                          action:@selector(moveToTheNextDaySwipe)];
		//UISwipeGestureRecognizerDirectionRight | UISwipeGestureRecognizerDirectionDown |  UISwipeGestureRecognizerDirectionUp
		[nrecognizer setDirection:(UISwipeGestureRecognizerDirectionLeft)];
        
		[self.TableViewList addGestureRecognizer:nrecognizer];
		//self.flashCardRecognizer = recognizer;
		self.pageNextNagigationRecognizer = nrecognizer;
		[nrecognizer release];
	}
	
	if (self.pagePrevNagigationRecognizer==nil && [self.TableViewList gestureRecognizers].count==TV_INI_GESTURES_COUNT + 1)
	{
		UISwipeGestureRecognizer *precognizer = [[UISwipeGestureRecognizer alloc] initWithTarget:self 
                                                                                          action:@selector(moveToPreviousSwipe)];
		//UISwipeGestureRecognizerDirectionRight | UISwipeGestureRecognizerDirectionDown |  UISwipeGestureRecognizerDirectionUp
		[precognizer setDirection:(UISwipeGestureRecognizerDirectionRight)];
		[self.TableViewList addGestureRecognizer:precognizer];
		//self.flashCardRecognizer = precognizer;
		self.pagePrevNagigationRecognizer = precognizer;
		[precognizer release];
	}
    // Do any additional setup after loading the view from its nib.
}

-(void)moveToTheNextDaySwipe
{
    [self.DateNav moveNext];
    /*MyDate *myNewDate = [[MyDate alloc] initWithDate:self.prayerDate];
     [myNewDate gotoNextDay];
     
     [self navigateToDate:myNewDate.curDate:YES:1];*/
}

-(void)moveToPreviousSwipe
{
    [self.DateNav movePrevious];
    /*
     MyDate *myNewDate = [[MyDate alloc] initWithDate:self.prayerDate];
     [myNewDate gotoPreviousDay];
     
     [self navigateToDate:myNewDate.curDate:YES:0];*/
}


-(void)insertDN
{
    if (self.DateNav==nil)
    {
        DateNavigationController *_dateNav = [DateNavigationController insertDateNav:self :self.curDate];
        
        [self.view addSubview:_dateNav.view];
        self.DateNav = _dateNav;
        [_dateNav release];
        
        self.DateNav.view.layer.masksToBounds = NO;
        //btn.layer.borderWidth = 1.0f;
        
        self.DateNav.view.layer.shadowColor = [UIColor blackColor].CGColor;
        self.DateNav.view.layer.shadowOpacity = 0.55;
        self.DateNav.view.layer.shadowRadius = 8;
        self.DateNav.view.layer.shadowOffset = CGSizeMake(3.0f, 3.0f);
    }
}

-(void)moveToNextDay:(DateNavigationController *)dvc withNewDate:(NSDate *)newDate
{
    [self.delegate calendarMoveNext:self];
    [self navigateToDate:YES :1];
}
-(void)moveToPrevDay:(DateNavigationController *)dvc withNewDate:(NSDate *)newDate
{
    [self.delegate calendarMovePrev:self];
    [self navigateToDate:YES :0];
}

-(void)navigateToDate :(BOOL)animate :(int)dir
{
    
    if (animate)
    {
        CATransition *animation = [CATransition animation];
        animation.type = kCATransitionPush;//@"rippleEffect";//kCATransitionReveal//@"oglFlip";//@"rippleEffect";// kCATransitionReveal;//rippleEffect
        //animation.type = @"genieEffect";
        animation.subtype = dir==1?kCATransitionFromRight:kCATransitionFromLeft;
        animation.duration = 0.25f;
        animation.timingFunction = UIViewAnimationCurveEaseInOut;
        //self.view.opacity = 1.0f;
        
        [self.TableViewList.layer addAnimation:animation forKey:@"transitionViewAnimation"];
        [NSTimer scheduledTimerWithTimeInterval:0.25f 
                                         target:self 
                                       selector:@selector(removeAnimations)
                                       userInfo:nil 
                                        repeats:NO];
    }
    
}

-(void)removeAnimations
{
    [self.TableViewList.layer removeAllAnimations];
}

- (void)viewDidUnload
{
    [super viewDidUnload];
    
    // Release any retained subviews of the main view.
    // e.g. self.myOutlet = nil;
}

- (void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
}

- (void)viewDidAppear:(BOOL)animated
{
    [super viewDidAppear:animated];
}

- (void)viewWillDisappear:(BOOL)animated
{
    [super viewWillDisappear:animated];
}

- (void)viewDidDisappear:(BOOL)animated
{
    [super viewDidDisappear:animated];
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation
{
    // Return YES for supported orientations
    return (interfaceOrientation == UIInterfaceOrientationPortrait);
}

#pragma mark - Table view data source

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
    
    // Return the number of sections.
    return [self.prayerSections count];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    NSArray *arr = [self.eventPrayerList objectAtIndex:section];
    // Return the number of rows in the section.
    return [arr count]==0?1:[arr count];
}

/*- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section
{
    return [self.prayerSections objectAtIndex:section];
}
 */


- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    NSArray *arr = [self.eventPrayerList objectAtIndex:indexPath.section];
    
    if ([arr count]==0)
    {
        return 18.0f;
    }
    else
    {
        return 44.0f;
    }
    
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section
{
    return CELL_HEADER_HEIGHT;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section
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
        
        _prayerTime.text = [NSString stringWithFormat:@"%@",[[self.PrayerTimes objectAtIndex:section-1] toString]];
        _prayerName.backgroundColor = [[UIColor alloc] initWithRed:0.5 green:0.5 blue:0.5 alpha:0.5f];//[self._colors objectAtIndex:section-1];
        _prayerTime.backgroundColor =  [[UIColor alloc] initWithRed:0.5 green:0.5 blue:0.5 alpha:0.5f];//[self._colors objectAtIndex:section-1];
        _prayerNameA.backgroundColor = [[UIColor alloc] initWithRed:0.5 green:0.5 blue:0.5 alpha:0.5f];
        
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
        //_prayerNameA.text = [NSString stringWithFormat:@" %@", [[Shared PrayerTimesLabelArabic] objectAtIndex:section-1]];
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
/*
- (NSString *)tableView:(UITableView *)tableView titleForFooterInSection:(NSInteger)section
{
    if (section>0)
    {
        return [[self.PrayerTimes objectAtIndex:section-1] toString];
    }
    return @"";
}
 */


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *CellIdentifier = @"Cell";
    
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    if (cell == nil) 
    {
        cell = [[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:CellIdentifier] autorelease];
    }
    
    NSArray *arr = [self.eventPrayerList objectAtIndex:indexPath.section];
    
    
    
    if ([arr count]==0)
    {
        cell.textLabel.text = @"";
        cell.detailTextLabel.text = @"No events ...";
        cell.detailTextLabel.textAlignment = UITextAlignmentCenter;
        cell.detailTextLabel.font = [UIFont fontWithName:@"Helvetica-Oblique" size:16.0f];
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
        PrayerEvent *pe = [[PrayerEvent alloc] initWithString:curEvent.eventIdentifier];
        if (pe!=nil)
        {
            UIImage *img = [UIImage imageNamed:[NSString stringWithFormat:@"icon_0%i.png", pe.prayerIndex]];
            UIImageView *imgV = [[UIImageView alloc] initWithImage:img];
            cell.accessoryView = imgV;
            [imgV release];
        }
        else {
            cell.accessoryView = nil;
        }
        
        cell.textLabel.numberOfLines = 2;
        cell.selectionStyle = UITableViewCellSelectionStyleBlue;
        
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
        cell.textLabel.font = [UIFont fontWithName:@"Helvetica-Bold" size:20.0f];
        cell.textLabel.textColor= [UIColor blackColor];
        
        //EKCalendar *curCal = [self.cals objectAtIndex:indexPath.row];
        UIImage *img= [UIImage imageNamed:@"CalColor.png"];
        cell.imageView.image = img;
        cell.imageView.backgroundColor = [[UIColor alloc] initWithCGColor:curEvent.calendar.CGColor];
    }
    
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
// Navigation logic may go here. Create and push another view controller.
/*
 <#DetailViewController#> *detailViewController = [[<#DetailViewController#> alloc] initWithNibName:@"<#Nib name#>" bundle:nil];
 // ...
 // Pass the selected object to the new view controller.
 [self.navigationController pushViewController:detailViewController animated:YES];
 [detailViewController release];
 */



- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    NSArray *arr = [self.eventPrayerList objectAtIndex:indexPath.section];
    
    
    if ([arr count]>0)
    {
        EKEvent *curEvent = [arr objectAtIndex:indexPath.row];
        [self.delegate calendarEditEvent:self
                                        :curEvent];
        self._curSelectedEventIndexPath = indexPath;
        
        [tableView deselectRowAtIndexPath:indexPath animated:YES];
        
        //UITableViewCell *cell =  [tableView cellForRowAtIndexPath:indexPath];
        
    }
    
}



@end
