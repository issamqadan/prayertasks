//
//  AddPrayerEventViewController.m
//  Guided Cal
//
//  Created by Issam Qadan on 11/18/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import "AddPrayerEventViewController.h"
#import "MyDate.h"
#import "MonthViewController.h"

static int TAG_SELECTVC_REPEAT=5001;
static int TAG_SELECTVC_ALARM = 5002;
static int TAG_SELECTVC_CALENDAR = 5003;

static NSString *emailRegEx =
@"(?:[a-z0-9!#$%\\&'*+/=?\\^_`{|}~-]+(?:\\.[a-z0-9!#$%\\&'*+/=?\\^_`{|}"
@"~-]+)*|\"(?:[\\x01-\\x08\\x0b\\x0c\\x0e-\\x1f\\x21\\x23-\\x5b\\x5d-\\"
@"x7f]|\\\\[\\x01-\\x09\\x0b\\x0c\\x0e-\\x7f])*\")@(?:(?:[a-z0-9](?:[a-"
@"z0-9-]*[a-z0-9])?\\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?|\\[(?:(?:25[0-5"
@"]|2[0-4][0-9]|[01]?[0-9][0-9]?)\\.){3}(?:25[0-5]|2[0-4][0-9]|[01]?[0-"
@"9][0-9]?|[a-z0-9-]*[a-z0-9]:(?:[\\x01-\\x08\\x0b\\x0c\\x0e-\\x1f\\x21"
@"-\\x5a\\x53-\\x7f]|\\\\[\\x01-\\x09\\x0b\\x0c\\x0e-\\x7f])+)\\])";

@implementation AddPrayerEventViewController

@synthesize bEventNotAccessible, btnDone, _contact, _initialPrayerIndex, _activeEventViewController, activePrayerEvent, curEvent, bEditMode, alertOptionsValues, _cals, alertOptions, bar, bRepeatEnabled, pickedRepeatOption, repeatOptions, sections, rows, _activeTXT, navController, _activeDate, txtBeforeOrAfer, txtDuration, txtGap, txtPrayerIndex, txtTitle, txtLocation, txtvNote, startDate, endDate, strTitle, strLocation, strNote, repeatOption, prayerTimes, delegate, seqBeforeOrAfter, prayerTimesList, pickedPrayer, iBeforeOrAfer, bufferPeriod, duration, pickedAlarmOptions, pickedCalendar, _deleteEvent, _curStrTitle, _curStrLocation, _curStrNote, _activeTextField;

-(void)dealloc
{
    [self._activeEventViewController release];
    [self.activePrayerEvent release];
    [self.curEvent release];
    [self.alertOptionsValues release];
    [self._cals release];
    [self.alertOptions release];
    [self.bar release];
    [self.repeatOptions release];
    [self.sections release];
    [self.rows release];
    [self._activeTXT release];
    [self.navController release];
    [self._activeDate release];
    [self.txtBeforeOrAfer release];
    [self.txtDuration release];
    [self.txtGap release];
    [self.txtPrayerIndex release];
    [self.txtTitle release];
    [self.txtLocation release];
    [self.txtvNote release];
    [self.startDate release];
    [self.endDate release];
    [self.strTitle release];
    [self.strLocation release];
    [self.strNote release];
    [self.prayerTimes release];
    [self.seqBeforeOrAfter release];
    [self.prayerTimesList release];
    [self._deleteEvent release];
    [self._curStrTitle release];
    [self._curStrLocation release];
    [self._curStrNote release];
    [self._activeTextField release];
    [self.btnDone release];

    [super dealloc];
}
- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) 
    {
        [self initilizeStuff];
        self.bEditMode = NO;
    }
    return self;
}

-(id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil andWithPrayerEvent:(PrayerEvent *)prayerEvent andWithEvent:(EKEvent *)event
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self)
    {
        [self initilizeStuff];
        self.activePrayerEvent = prayerEvent;
        self.curEvent = event;
        self.bEditMode = YES;
        
        
        self._curStrTitle= event.title;
        self._curStrLocation = event.location;
        self._curStrNote = event.notes;
        
        self.pickedCalendar = [self._cals indexOfObject:self.curEvent.calendar];
        self.pickedAlarmOptions = prayerEvent.m_alertOption;
        self.pickedRepeatOption = prayerEvent.m_repeatOption;
        
        self.bRepeatEnabled =self.pickedRepeatOption==0?NO:YES;
    }
    return self;
}

-(void)initilizeStuff
{
    //self.pickedCalendar=-1;
    self._contact = @"";
    self.pickedCalendar = [self getDefaultCalendarIndex];
    self.alertOptions = @"Never,At time of event,5 minutes before,10 minutes before,15 minutes before,30 minutes before,45 minutes before,1 hour before,1 hour 30 minutes before, 2 hours before,3 hours before,4 hours before,1 day before,2 days before";
    self.alertOptionsValues = @"-1,0,5,10,15,30,45,60,90,120,180,240,1440,2880";
    self.sections = [[NSMutableArray alloc] initWithObjects:@"0", @"1", @"2", @"3", @"4", nil];
    self.rows = [[NSMutableArray alloc] initWithObjects:@"0", @"1", nil];
    self.repeatOptions =[[NSMutableArray alloc] initWithObjects:@"Never", @"Every Day", @"Every Week", @"Every 2 weeks", @"Every Month", @"Every Year", nil];
    //self.startDate = self._activeDate;
    
    CGRect frame = self.prayerTimes.frame;
    self.pickedRepeatOption = 0;
    //self.prayerTimes.frame = CGRectMake(frame.origin.x, frame.origin.y, frame.size.width, 460-216-44);
    
    
    // Custom initialization
    //[self.navigationController addChildViewController:self];
    
}

- (void)didReceiveMemoryWarning
{
    // Releases the view if it doesn't have a superview.
    [super didReceiveMemoryWarning];
    
    // Release any cached data, images, etc that aren't in use.
}

#pragma mark - View lifecycle

- (void)viewDidLoad
{
    [super viewDidLoad];
    self.bar.tintColor = [Shared getCommonColor];
    self.prayerTimes.contentInset =  UIEdgeInsetsMake(0, 0, 216, 0);
    
    if (bEditMode && self.prayerTimes.tableFooterView == nil)
    {
        //self.txtTitle.text = self._curStrTitle;
        //self.txtLocation.text = self._curStrLocation;
        //self.txtvNote.text = self._curStrNote;
        self._deleteEvent = [[UIButton alloc] initWithFrame:CGRectMake(10, 5, 300, 45)];
        //self._deleteEvent.layer.cornerRadius = 5.0f;
        //self._deleteEvent.layer.borderColor = [[UIColor grayColor] CGColor];
        self._deleteEvent.titleLabel.font = [UIFont fontWithName:@"Helvetica-Bold" size:22.0f];
        //[self._deleteEvent setTitleShadowColor:[UIColor blackColor] forState:UIControlStateNormal];
        self._deleteEvent.layer.borderWidth = 0.5f;
        self._deleteEvent.backgroundColor = [[UIColor alloc] initWithRed:0.75 green:0 blue:0 alpha:1];
        [self._deleteEvent setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        [self._deleteEvent setTitle:@"Delete Event" forState:UIControlStateNormal];
        
        [self._deleteEvent addTarget:self 
                              action:@selector(deleteEvent:) 
                    forControlEvents:UIControlEventTouchUpInside];
        
        [Shared addGradient:self._deleteEvent];
        
        UIView *__footerView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 320, 55)];
        [__footerView addSubview:self._deleteEvent];
        
        self.prayerTimes.tableFooterView =__footerView;
        [__footerView release];
        
        if (self.bRepeatEnabled)
        {
            [self addRepeatEndDateRow];
        }
    }
    /*UINavigationController *nav = ((Prayer_TasksAppDelegate *)[Shared appDelegate]).navigationController;
    UIWindow *window = ((Prayer_TasksAppDelegate *)[Shared appDelegate]).window;
    window.rootViewController = self;
    [nav addChildViewController:self];*/
    

    
    //self._activeTXT = self.txtTitle;
    //self.view.window.rootViewController = self.navController;
    
    // Do any additional setup after loading the view from its nib.
}

-(void)deleteEvent:(id)sender
{
   
    [self.delegate deleteCurrentEvent:self];
}

- (void)viewDidUnload
{
    [super viewDidUnload];
    // Release any retained subviews of the main view.
    // e.g. self.myOutlet = nil;
}

- (void)viewWillAppear:(BOOL)animated
{
    [self.navigationController setNavigationBarHidden:YES];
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

-(IBAction)pressCancel:(id)sender
{
    [self.delegate cancelled:self];
    [self dismissModalViewControllerAnimated:YES];
}

-(void)itemSelected:(ItemSelectViewController *)itemSelectViewController withItemIndexSelected:(int)selectedIndex
{
    //self.pickedPrayer = selectedIndex;
    /*itemSelectViewController.curCell.textLabel.text = [NSString stringWithFormat:@"Prayer selected %@", [itemSelectViewController.choices objectAtIndex:selectedIndex]];*/
    if (itemSelectViewController.tag==TAG_SELECTVC_REPEAT)
    {
        self.pickedRepeatOption = selectedIndex;
        self.bRepeatEnabled =self.pickedRepeatOption==0?NO:YES;
        [self addRepeatEndDateRow];
        NSLog(@"Picked Repeat Option: %@", [self.repeatOptions objectAtIndex:self.pickedRepeatOption]);
    }
    else if (itemSelectViewController.tag == TAG_SELECTVC_ALARM)
    {
        self.pickedAlarmOptions = selectedIndex;
        NSArray *indexPathsArray = [NSArray arrayWithObjects: [NSIndexPath indexPathForRow:0 inSection:4], nil];
        //UITableViewCell *cell = [self.prayerTimes cellForRowAtIndexPath:[NSIndexPath indexPathForRow:0 inSection:4]];
        
        //cell.detailTextLabel.text = [[self.alertOptions componentsSeparatedByString:@","] objectAtIndex:self.pickedAlarmOptions];
        [self.prayerTimes beginUpdates];
        [self.prayerTimes reloadRowsAtIndexPaths:indexPathsArray withRowAnimation:UITableViewRowAnimationFade];
        [self.prayerTimes endUpdates];
        
    }
    else if (itemSelectViewController.tag == TAG_SELECTVC_CALENDAR) //
    {
        if (self.pickedCalendar!= selectedIndex)
        {
            self.bEditMode = NO;
            self.pickedCalendar = selectedIndex;
        
            NSArray *indexPathsArray = [NSArray arrayWithObjects: [NSIndexPath indexPathForRow:0 inSection:5], nil];
            //UITableViewCell *cell = [self.prayerTimes cellForRowAtIndexPath:[NSIndexPath indexPathForRow:0 inSection:5]];
            [self.prayerTimes beginUpdates];
            [self.prayerTimes reloadRowsAtIndexPaths:indexPathsArray withRowAnimation:UITableViewRowAnimationFade];
            [self.prayerTimes endUpdates];
        }
        
    }
    else // no idea 
    {
    
    }
}

-(void)addRepeatEndDateRow
{
    NSArray *indexPathsArray = [NSArray arrayWithObjects: [NSIndexPath indexPathForRow:1 inSection:2], nil];
    
    UITableViewCell *cell = [self.prayerTimes cellForRowAtIndexPath:[NSIndexPath indexPathForRow:1 inSection:2]];
    
    BOOL bCellAlreadyExist = cell!=nil;
	
    //[self.tblQuitTime beginUpdates];
	
	if (self.bRepeatEnabled)
	{
        self.endDate = [[self.startDate dateAtStartOfDay] addTimeInterval:D_YEAR * 1];
        if (!bCellAlreadyExist)
        {
            [self.prayerTimes insertRowsAtIndexPaths:indexPathsArray withRowAnimation:UITableViewRowAnimationTop];
        }
	}
	else
	{
        if (bCellAlreadyExist)
        {
            [self.prayerTimes deleteRowsAtIndexPaths:indexPathsArray withRowAnimation:UITableViewRowAnimationTop];
        }
	}
    
    NSArray *repeatIndexPathsArray = [NSArray arrayWithObjects: [NSIndexPath indexPathForRow:0 inSection:2], nil];
    [self.prayerTimes beginUpdates];
    [self.prayerTimes reloadRowsAtIndexPaths:repeatIndexPathsArray withRowAnimation:UITableViewRowAnimationNone];
    [self.prayerTimes endUpdates];
}

-(void)itemSelectionCancelled:(ItemSelectViewController *)itemSelectViewController
{
    int itemToCancel = 2;
    
    if (itemSelectViewController.tag == TAG_SELECTVC_ALARM)
    {
        itemToCancel = 4;
    }
    else if (itemSelectViewController.tag == TAG_SELECTVC_CALENDAR)
    {
        itemToCancel = 5;
    }
    [self.prayerTimes deselectRowAtIndexPath:[NSIndexPath indexPathForRow:0 inSection:itemToCancel] animated:YES];
}

-(void)prayerPickerCancelled:(PrayerPickerViewController *)prayerPickerViewController
{
    [self.prayerTimes deselectRowAtIndexPath:[NSIndexPath indexPathForRow:0 inSection:1] animated:YES];
}

-(void)prayerIsPicked:(PrayerPickerViewController *)prayerPickerViewController withPrayerIndex:(int)prayerIndex andWithDate:(NSDate *)pickedDate andWithDuration:(int)iDuration andWithGAP:(int)iGapValue andWithBeforeOrAfter:(int)iBeforeOrAfter
{
    //self.txtGap.text = [NSString stringWithFormat:@"%i", iGapValue];
    //self.txtBeforeOrAfer.text = [NSString stringWithFormat:@"%i", iBeforeOrAfter];
    //self.txtDuration.text = [NSString stringWithFormat:@"%i", iDuration];
    self.pickedPrayer = prayerIndex;
    self.startDate = pickedDate;
    self.bufferPeriod = iGapValue;
    self.iBeforeOrAfer = iBeforeOrAfter;
    self.duration = iDuration;
    
    NSIndexPath *indexPath = [NSIndexPath indexPathForRow:0 inSection:1];
    
    [self performSelector:@selector(updatePrayerCell) withObject:nil afterDelay:0.25f];
    //UITableViewCell *cell = [self.prayerTimes cellForRowAtIndexPath:indexPath];
    //cell.selectionStyle = UITableViewCellSelectionStyleGray;
    [self.prayerTimes selectRowAtIndexPath:indexPath 
                                  animated:YES 
                            scrollPosition:UITableViewScrollPositionNone];
        //[self.prayerTimes reloadData];
}

-(void)updatePrayerCell
{
    NSIndexPath *indexPath = [NSIndexPath indexPathForRow:0 inSection:1];
    
    [self.prayerTimes beginUpdates];
    [self.prayerTimes reloadRowsAtIndexPaths:[[NSArray alloc] initWithObjects:indexPath, nil] withRowAnimation:UITableViewRowAnimationFade];
    [self.prayerTimes endUpdates];
    
    //UITableViewCell *cell = [self.prayerTimes cellForRowAtIndexPath:indexPath];
    //cell.selectionStyle = UITableViewCellSelectionStyleBlue;
    
}

-(void)textEntered:(InviteContactViewController *)controller
{
    self._contact = controller._contact;
    NSLog(@"%@", self._contact);
    
    NSIndexPath *indexPath = [NSIndexPath indexPathForRow:0 inSection:3];
    
    [self.prayerTimes beginUpdates];
    [self.prayerTimes reloadRowsAtIndexPaths:[[NSArray alloc] initWithObjects:indexPath, nil] withRowAnimation:UITableViewRowAnimationFade];
    [self.prayerTimes endUpdates];
    //[self.prayerTimes deselectRowAtIndexPath:indexPath animated:YES];
}

-(IBAction)pressDone:(id)sender
{
   // MyDate *myStart = [[MyDate alloc]initWithDay:16 andWithMonth:12 andWithYear:2011];
   // MyDate *MyEnd = [[MyDate alloc]initWithDay:16 andWithMonth:12 andWithYear:2012];
    //self.pickedPrayer = [self.txtPrayerIndex.text intValue];;
    //self.bufferPeriod = [self.txtGap.text intValue];
    //self.iBeforeOrAfer = [self.txtBeforeOrAfer.text intValue];
    
    NSLog(@"self.pickedPrayer=%i, self.startDate = %@, self.bufferPeriod = %i,  self.iBeforeOrAfer=%i,  self.duration=%i", self.pickedPrayer,self.startDate, self.bufferPeriod,  self.iBeforeOrAfer,  self.duration);
    self.strNote = self._curStrNote;//@"amazing Thing!";
    self.strTitle =self._curStrTitle;//self.txtTitle.text;// @"Amazing cool prayer";
    self.strLocation = self._curStrLocation;// self.txtLocation.text;//@"anywhere";
    //self.startDate = self._activeDate;////[NSDate date];//myStart.curDate;
    //self.endDate = [self.startDate addTimeInterval:D_YEAR * 1];
    
    if (self._activeTextField!=nil)
    {
        if ([self._activeTextField.placeholder isEqualToString:@"Title"])
        {
            self.strTitle = self._activeTextField.text;
        }
        else if ([self._activeTextField.placeholder isEqualToString:@"Location"])
        {
            self.strLocation = self._activeTextField.text;
            
        }
        else if([self._activeTextField.placeholder isEqualToString:@"Notes"])
        {
            self.strNote = self._activeTextField.text;
        }
        else 
        {
            
        }
    }
    
    EKCalendar *__pickedCal = [[Shared getCaledandar] objectAtIndex:self.pickedCalendar];//[self._syncEventStore calendarWithIdentifier:(NSString *)
    
    SavedSettings *settings = [Shared getSettings];
    
    if (!__pickedCal.type == EKCalendarTypeLocal && self.bRepeatEnabled && !settings.bDontWarnMeAboutUpdatingNoneLocalCalendar) 
    {
        UIActionSheet *action = [[UIActionSheet alloc] initWithTitle:@"You are about to add or update a repeatable event to a non-local calendar. This operation may take several minutes depending on the number of event instances to be updated. Picking the local calendar will not exhibit this problem. Are you sure you want to continue with your current selection? \n\n(Please read \"Known Issues\" in Settings)" 
                                                            delegate:self 
                                                   cancelButtonTitle:@"Cancel" 
                                              destructiveButtonTitle:@"Yes" 
                                                   otherButtonTitles:@"Yes! Don't ask me again!",nil];
        action.actionSheetStyle = UIActionSheetStyleBlackTranslucent;
        [action showInView:self.view];
    }
    else 
    {
        [NSTimer scheduledTimerWithTimeInterval:0.5 
                                         target:self 
                                       selector:@selector(callDelegate) 
                                       userInfo:nil 
                                        repeats:NO];
        
        //[self.delegate pickedEventOptions:self];
        [self dismissModalViewControllerAnimated:YES];
        
    }
    
    //NSArray *_cals = [NSArray arrayWithObject:__pickedCal];//[self._syncEventStore defaultCalendarForNewEvents]];
    //[_cals release];
    
    // Fetch all events that match the predicate.

    
   // [myStart release];
   // [MyEnd release];
    
    
    
        
}

- (void)actionSheet:(UIActionSheet *)actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex
{
    BOOL bAddEvent=(buttonIndex==0 || buttonIndex==1)?YES:NO;
    
    if (buttonIndex==1)
    {
        SavedSettings *settings = [Shared getSettings];
        settings.bDontWarnMeAboutUpdatingNoneLocalCalendar = YES;
        [settings saveSettings];
    }
        
    if (bAddEvent)
    {
        [NSTimer scheduledTimerWithTimeInterval:0.5 
                                         target:self 
                                       selector:@selector(callDelegate) 
                                       userInfo:nil 
                                        repeats:NO];
        
        //[self.delegate pickedEventOptions:self];
        [self dismissModalViewControllerAnimated:YES];
    }
    
}
-(void)callDelegate
{
    [self.delegate pickedEventOptions:self];
}

#pragma mark - Table view data source

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    CGFloat _height = 44.0f;
    
    NSInteger _section =indexPath.section;
    NSInteger _row = indexPath.row;
    
    switch (_section) 
    {
        case 0:
            
            break;
        
        case 1:
            
            _height = 100.0f;
            break;
            
        default:
            break;
    }
    
    return _height;
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
//#warning Potentially incomplete method implementation.
    // Return the number of sections.
    return 6;//[self.sections count];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{

    // Return the number of rows in the section.
    //return [self.prayerTimesList count];
    
    if (section==0)
    {
        return 2;//[self.rows count];
    }
    else if (section==2)
    {
        if (self.bRepeatEnabled)
        {
            return 2;
        }
        else
        {
            return 1;
        }
    }
    else
    {
        return 1;//[self.rows count] -1;
    }
    /*
    switch (section) 
    {
        case 0:
            return 2;
            
        case 1:
            return 1;
            
        case 2:
            return 1;
            
        case 3:
            return 1;
            
        case 4:
            return 1
            
        default:
            return 1;
            break;
    }
    return 1;*/
}

-(void)showKeys
{
    
}

-(NSIndexPath *)getIndexPathForTag:(int)tag
{
    NSInteger _section = (int) (tag/100);
    NSInteger _row = tag - (_section * 100);
    
    NSIndexPath *_indexPath = [NSIndexPath indexPathForRow:_row inSection:_section];
    
    return _indexPath;
}

-(NSString *)getPickedPrayerCaption
{
    NSArray *prayerTitle = [[Shared getPrayerTitles:self.pickedPrayer
                                                  :NO] componentsSeparatedByString:@":"];
    NSString *prayerCap = [prayerTitle objectAtIndex:0];
    if ([prayerTitle count]==2) 
    {
        prayerCap = [NSString stringWithFormat:@"%@ %@", prayerCap, [prayerTitle objectAtIndex:1]];
    }
    NSString *beforeOrAfterString = self.iBeforeOrAfer==0?@"Before":@"After";
    NSString *prayerStr =[NSString stringWithFormat:@"%@",prayerCap];
    
    NSString *str = [NSString stringWithFormat:@"%@\n", [Shared getDateStringMedium:self.startDate]];
    str = [NSString stringWithFormat:@"%@%i minutes \n%@\n", str, self.bufferPeriod, prayerStr];
    str = [NSString stringWithFormat:@"%@%i minutes", str, self.duration];
    
    return str;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *CellIdentifier = @"AddPrayerCell";
    static NSString *txtCellIdentifier = @"AddPrayerCellTXT";
    
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    TextFieldCell *txtCell = (TextFieldCell *)[tableView dequeueReusableCellWithIdentifier:txtCellIdentifier];
    
    int section = indexPath.section;
    
    if (cell == nil || txtCell == nil) 
    {
        if (section==0 || section == 5)
        {
            UIViewController *temporaryController = [[UIViewController alloc] initWithNibName:@"TextFieldCell" bundle:nil];
            txtCell = (TextFieldCell *)temporaryController.view;
            txtCell.TextField.tag = (indexPath.section * 100) + indexPath.row;
            txtCell.TextField.delegate = self;
            txtCell.selectionStyle = UITableViewCellSelectionStyleNone;
            [txtCell resize:txtCell.TextField];
            //txtCell.TextField.frame.size.width = txtCell.frame.size.width;
            
            //[txtCell.TextField addTarget:self action:@selector(handleTxtChanges:) forControlEvents:UIControlEventEditingDidEnd];
            
            [temporaryController release];
            
            
        }
        else
        {
            if (indexPath.section==1)
            {
                cell = [[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:CellIdentifier] autorelease];
            }
            else
            {
                cell = [[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:CellIdentifier] autorelease];
            }
            cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
            //cell.textLabel.
            
            //cell.de
        }
    }
    
    switch (section) 
    {
        case 0: // title + location
        {
            if (indexPath.row==0)
            {
                txtCell.TextField.placeholder= @"Title";
                txtCell.TextField.delegate = self;
                if (self.bEditMode)
                {
                    //self.txtTitle.text = self.curEvent.title;
                    NSLog(@"Saved Title = %@", self._curStrTitle);
                    self.txtTitle.text = self._curStrTitle;
                    txtCell.TextField.text = self._curStrTitle;
                    //txtCell.TextField.text = self.txtTitle.text;
                }
                else 
                {
                    txtCell.TextField.text = [self.txtTitle.text length]==0?@"":self.txtTitle.text;
                }
                
                //self.txtTitle = txtCell.TextField;
                
                
                if ([txtCell.TextField.text length] ==0)
                {
                    [txtCell.TextField becomeFirstResponder];
                    //[self.txtTitle becomeFirstResponder];
                }
            }
            else if (indexPath.row==1)
            {
                txtCell.TextField.placeholder = @"Location";
                if (bEditMode)
                {
                    NSLog(@"Saved loc = %@", self._curStrLocation);
                    self.txtLocation.text = self._curStrLocation;
                    txtCell.TextField.text = self._curStrLocation;
                }
                else 
                {
                    txtCell.TextField.text = [self.txtLocation.text length]==0?@"":self.txtLocation.text;
                }
                //self.txtLocation = txtCell.TextField;
                
            }

        
            break;
        }
        case 1: // pick prayer
        {
            //cell.textLabel.font = [UIFont fontWithName:@"Helvetica-Bold" size:22.0f];
            NSString *beforeOrAfterString = self.iBeforeOrAfer==0?@"Before":@"After";
            cell.textLabel.numberOfLines = 4;
            cell.textLabel.text = [NSString stringWithFormat:@"Date\nAt\n%@\nDuration", beforeOrAfterString];
            cell.detailTextLabel.numberOfLines = 4;
            cell.detailTextLabel.text = [self getPickedPrayerCaption];
            cell.detailTextLabel.textAlignment = UITextAlignmentRight;
            //cell.textLabel.
            break;
        }
        case 2: // repeat
        {
            
            if (indexPath.row==0)
            {
                cell.textLabel.text = @"Repeat";
                cell.detailTextLabel.text = [self.repeatOptions objectAtIndex:self.pickedRepeatOption];
            }
            else
            {
                cell.textLabel.text = @"End Repeat";
                cell.detailTextLabel.text = [Shared getDateStringMedium:self.endDate];
            }
            break;
        }
        /*case 3: // invitees
        {
            NSPredicate *regExPredicate = [NSPredicate predicateWithFormat:@"SELF MATCHES %@", emailRegEx];
            BOOL myStringMatchesRegEx = [regExPredicate evaluateWithObject:self._contact];
            
            cell.textLabel.text =[NSString stringWithFormat:@"Invitees - Not available"];//%@", self._contact];
            if (myStringMatchesRegEx)
                cell.detailTextLabel.text = self._contact;
            break;
        }*/
        case 3: // alert
        {
            cell.textLabel.text = @"Alert";
            cell.detailTextLabel.text = [[self.alertOptions componentsSeparatedByString:@","] objectAtIndex:self.pickedAlarmOptions];
            break;
        }
        case 4: // calendar selection
        {
            cell.textLabel.text = @"Calendar";
            if (self.bEditMode)
            {
                self.pickedCalendar = [self._cals indexOfObject:self.curEvent.calendar];
            }
            if (self.pickedCalendar==-1)
            {
                //cell.detailTextLabel.text = [Shared getDefaultCalendar].title;
                self.pickedCalendar = [self getDefaultCalendarIndex];
            }
            
            //else 
            //{
            
            cell.detailTextLabel.text = ((EKCalendar *)[self._cals objectAtIndex:self.pickedCalendar]).title;
            //}
            
            break;
        }
        case 5: // notes
        {
            txtCell.TextField.placeholder = @"Notes";
            if (bEditMode)
            {
                NSLog(@"Saved notes = %@", self._curStrNote);
                self.txtvNote.text = self._curStrNote;
                txtCell.TextField.text = self._curStrNote;
            }
            else 
            {
                txtCell.TextField.text = [self.txtvNote.text length]==0?@"":self.txtvNote.text;
            }
            
            //txtCell.TextField.placeholder = @"Notes";
            break;
        }
        default:
            break;
    }
    
    if (section==0 || section == 5)
        return txtCell;
    else
        return cell;
    
    /*if (section==1)
    {
        cell.textLabel.text = @"Pick prayer times";
        return cell;
    }
    else
    {
        if (section==0)
        {
            if (indexPath.row==0)
            {
                txtCell.TextField.placeholder= @"Title";
                //self.txtTitle = txtCell.TextField;
                txtCell.TextField.text = [self.txtTitle.text length]==0?@"":self.txtTitle.text;
                if ([txtCell.TextField.text length] ==0)
                {
                    [txtCell.TextField becomeFirstResponder];
                    //[self.txtTitle becomeFirstResponder];
                }
            }
            else if (indexPath.row==1)
            {
                txtCell.TextField.placeholder = @"Location";
                //self.txtLocation = txtCell.TextField;
                txtCell.TextField.text = [self.txtLocation.text length]==0?@"":self.txtLocation.text;
            }
        }
        else if (section==2)
        {
            txtCell.TextField.placeholder = @"Gap";
            txtCell.TextField.text = [self.txtGap.text length]==0?@"":self.txtGap.text;
            //self.txtGap = txtCell.TextField;
        }
        else if (section==3)
        {
            txtCell.TextField.placeholder = @"Duration";
            txtCell.TextField.text = [self.txtDuration.text length]==0?@"":self.txtDuration.text;
            //self.txtDuration = txtCell.TextField;
        }
        else if (section==4)
        {
            
            txtCell.TextField.placeholder = @"Before";
            txtCell.TextField.text = [self.txtBeforeOrAfer.text length]==0?@"":self.txtBeforeOrAfer.text;
            //self.txtBeforeOrAfer = txtCell.TextField;
            
        }
        else
        {
            
        }
        
        return txtCell;
    }*/
}

/*
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *CellIdentifier = @"AddPrayerCell";
    
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    TextFieldCell *txtCell = (TextFieldCell *)[tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    
    
    
    //NSArray *visibleCells = tableView.visibleCells;
    
    //if (![tableView.visibleCells containsObject: cell]) 
    //{
    //    return nil;
    //}
    
    NSLog(@"\n-->Section = %i \n-->Row=%i", indexPath.section, indexPath.row);
    //UITextField *txt = nil;
    
    int section = indexPath.section;
    
    if (cell == nil) 
    {
        if (section==1)
        {
            
            cell = [[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:CellIdentifier] autorelease];
        }
        else
        {
            //TextFieldCell *cell = (TextFieldCell *)[tableView dequeueReusableCellWithIdentifier:CellIdentifier];
            
            //TextFieldCell *cell = (TextFieldCell *)cell;
            UIViewController *temporaryController = [[UIViewController alloc] initWithNibName:@"TextFieldCell" bundle:nil];
            
            txtCell = (TextFieldCell *)temporaryController.view;
            
            
        }
        
       /* if (0==section || 2==section || 3==section || 4==section )
        {
            UITextField *txt = [[UITextField alloc] initWithFrame:CGRectMake(0, 10, 270, 33)];
            txt.borderStyle = UITextBorderStyleNone;
            txt.delegate = self;
            txt.keyboardType = UIKeyboardTypeDefault;
            //txt.returnKeyType = UIReturnKeyDone;
            txt.tag = (indexPath.section * 100) + indexPath.row;
            
            //[cell.contentView addSubview:txt];
            
            cell.accessoryView = txt;
            [txt release];
        }*/
    //}
    
    
    /*UITextField *FoundTxt = nil;
    
    if (0==section || 2==section || 3==section || 4==section )
    {
     //   FoundTxt = (UITextField *)[tableView viewWithTag:(indexPath.section * 100) + indexPath.row];
        FoundTxt = (UITextField *)cell.accessoryView;
    }
     
        
        //[cell.contentView addSubview:txt];
    
    if (section==1)
    {
        cell.textLabel.text = @"Pick prayer times";
    }
    else
    {
        //TextFieldCell *cell = (TextFieldCell *)cell;
        
        if (section==0)
        {
            
            if (indexPath.row==0)
            {
                txtCell.TextField.placeholder= @"Title";
                self.txtTitle = txtCell.TextField;
                
                //if ([FoundTxt.placeholder length]==0)
                //{
                    //FoundTxt.placeholder = @"Title";
                    //self.txtTitle = FoundTxt;//(UITextField *)cell.accessoryView;;
                    //self.txtTitle.placeholder = @"Title";
                //}
                if ([self.txtTitle.text length] ==0)
                {
                    [self.txtTitle becomeFirstResponder];
                }
                //self._activeTXT = self.txtTitle;
                
                //[NSTimer timerWithTimeInterval:.5 target:self selector:@selector(showKeys) userInfo:nil repeats:NO];
                //[txt release];
            }
            else if (indexPath.row==1)
            {
                //FoundTxt = (UITextField *)cell.accessoryView;
                
                txtCell.TextField.placeholder = @"Location";
                self.txtLocation = txtCell.TextField;
               
                //self.txtLocation.placeholder = @"Location";
                // [txt release];
            }
        }
       /* else if (section==1)
        {
            cell.textLabel.text = @"Pick prayer times";
        }
        else if (section==2)
        {
            //[cell addSubview:txt];
            //FoundTxt = (UITextField *)cell.accessoryView;
            txtCell.TextField.placeholder = @"Enter in minutes after or before time";
            self.txtGap = txtCell.TextField;//(UITextField *)cell.accessoryView;//txt; 

            //self.txtGap.placeholder = @"Enter in minutes after or before time";
        }
        else if (section==3)
        {
            //[cell addSubview:txt];
            txtCell.TextField.placeholder = @"Duration";
            self.txtDuration = txtCell.TextField;//(UITextField *)cell.accessoryView;
            
            //self.txtDuration.placeholder = @"Duration";
        }
        else if (section==4)
        {
            //[cell addSubview:txt];
            //FoundTxt = (UITextField *)cell.accessoryView;
            txtCell.TextField.placeholder = @"Before OR after [-1, 1]";
            self.txtBeforeOrAfer = txtCell.TextField;//(UITextField *)cell.accessoryView;//txt;
            //self.txtBeforeOrAfer.placeholder = @"Before OR after [-1, 1]";
        }
        else
        {
            
        }
    }

    
    
    

   /* if (section==1)
    {
        cell.textLabel.text = @"Pick prayer times";
        cell.selectionStyle = UITableViewCellSelectionStyleGray;
    }
    else
    {
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
    }
*/
    
        
        /*switch (indexPath.section) 
        {
            case 0:
                [cell addSubview:txt];
                
                if (indexPath.row==0)
                {
                    txt.placeholder = @"Title";
                    self.txtTitle = txt;
                    if ([self.txtTitle.text length] ==0)
                    {
                        [self.txtTitle becomeFirstResponder];
                    }
                    self._activeTXT = self.txtTitle;

                    //[NSTimer timerWithTimeInterval:.5 target:self selector:@selector(showKeys) userInfo:nil repeats:NO];
                    //[txt release];
                }
                else if (indexPath.row==1)
                {
                    txt.placeholder = @"Location";
                    self.txtLocation = txt;
                   // [txt release];
                }
                break;
            case 1:
                cell.textLabel.text = @"Pick prayer times";
                //txt.placeholder = @"Prayer time index: [0-4]";
                //self.txtPrayerIndex = txt;
                //[txt release];
                break;
            case 2:
                [cell addSubview:txt];
                txt.placeholder = @"Enter in minutes after or before time";
                self.txtGap = txt;
                //[txt release];
                break;
            case 3:
                [cell addSubview:txt];
                txt.placeholder = @"Duration";
                self.txtDuration = txt;
                break;
            case 4:
                [cell addSubview:txt];
                txt.placeholder = @"Before OR after [-1, 1]";
                self.txtBeforeOrAfer = txt;
                break;
            default:
                //return 1;
                break;
        }
        
        [txt release];

        
        
    
    // Configure the cell...
    //[txt release];
    
    if (section==1)
        return cell;
    else
        return txtCell;
}
         */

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
    /*switch (indexPath.section) 
    {
        case 0:
    }*/
    
    UITableViewCell *cell = [tableView cellForRowAtIndexPath:indexPath];
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    
   //[[ItemSelectViewController alloc] initWithNibName:@"ItemSelectViewController" bundle:nil withChoices:[[NSMutableArray alloc] initWithObjects:@"Fajr", @"Shuruq", @"Thuhr", @"Asr", @"Maghrib", @"Isha", nil] andWithMsg:@"Pick any of the prayer"];
    
    switch (indexPath.section) 
    {
        case 0:
        {
            //self._activeTXT=indexPath.row==0?self.txtTitle:self.txtLocation;
            break;
        }
        case 1: //prayer index
        {
             
            PrayerPickerViewController *prayerPicker = [[PrayerPickerViewController alloc] initWithNibName:@"PrayerPickerViewController" bundle:nil withPickedDate:self._activeDate];
            prayerPicker.delegate = self;
            
            prayerPicker._pickedDate = self.startDate;
            prayerPicker._prayerIndex = self.pickedPrayer;
            prayerPicker._duration = self.duration;
            prayerPicker._beforeOrAfter = self.iBeforeOrAfer;
            prayerPicker._gapValue = self.bufferPeriod;
            
            [self.navigationController pushViewController:prayerPicker
                                          animated:YES];
            
            //self.navController = [[UINavigationController alloc] initWithRootViewController:self];
            //[self presentModalViewController:prayerPicker animated:YES];
            //UINavigationController *nav =((Prayer_TasksAppDelegate *) [Shared appDelegate]).navigationController;
            //[self.navigationController pushViewController:prayerPicker animated:YES];
            [prayerPicker release];
            
            break;
        }
        case 2:
        {
            if (indexPath.row==0)
            {
                ItemSelectViewController *repeatSelect = [[ItemSelectViewController alloc] initWithNibName:@"ItemSelectViewController" bundle:nil withChoices:self.repeatOptions andWithMsg:@""] ;//]@"Pick the repeat option for this event"];
                repeatSelect.delegate = self;
                repeatSelect.selection = self.pickedRepeatOption;
                repeatSelect.bNav = YES;
                repeatSelect.tag = TAG_SELECTVC_REPEAT;
                repeatSelect.view.backgroundColor = [UIColor groupTableViewBackgroundColor];
                //[self presentModalViewController:repeatSelect animated:YES];
                [self.navigationController pushViewController:repeatSelect
                                                     animated:YES];
                
                [repeatSelect release];
            }
            else
            {
                DatePickerViewController *datePicker = [[DatePickerViewController alloc] initWithNibName:@"DatePickerViewController" bundle:nil];
                datePicker.repeatStartDate = self.startDate;
                datePicker.endDate = self.endDate;
                datePicker.delegate = self;
                datePicker.title = @"End Date";
                
                [self.navigationController pushViewController:datePicker animated:YES];
                [datePicker release];
                
            }
            
            //[tableView scrollToRowAtIndexPath:indexPath atScrollPosition:UITableViewScrollPositionTop animated:YES];
            //self._activeTXT = self.txtGap;
            break;
        }
        /*case 3:
        {
            //NSIndexPath *indexPath = [NSIndexPath indexPathForRow:0 inSection:3];
            
            //UITableCellView *cell = [tableView cellForRowAtIndexPath:indexPath];
            InviteContactViewController *contact = [[InviteContactViewController alloc] initWithNibName:@"InviteContactViewController" bundle:nil];
            contact.delegate = self;
            contact._contact = cell.detailTextLabel.text;
            
            [self.navigationController pushViewController:contact animated:YES];
            [contact release];*/

            
            //[self dismissModalViewControllerAnimated:YES];
            //[self.delegate cancelled:self];
            
            //[self performSelector:@selector(editThisAsEvent:) withObject:nil afterDelay:1.0f];
            /*EKEventEditViewController *editEvent = [[EKEventEditViewController alloc] initWithNibName:nil bundle:nil];
            editEvent.event = self.curEvent;
            editEvent.delegate = (RootViewController *)[Shared getRootViewController];
            
            [self presentModalViewController:editEvent animated:YES];
            [editEvent release];*/
        //}
            //[tableView scrollToRowAtIndexPath:indexPath atScrollPosition:UITableViewScrollPositionTop animated:YES];
            //self._activeTXT = self.txtDuration;
            //[self._activeTXT resignFirstResponder];
            //break;
        case 3:
        {
            //self.alertOptions
            //[[NSMutableArray alloc] initWithArray:[self.alertOptions componentsJoinedByString:@","]]
            NSMutableArray *_alertOptions =  [[NSMutableArray alloc] initWithArray: [self.alertOptions componentsSeparatedByString:@","]];
            ItemSelectViewController *alertSelectionOptions = [[ItemSelectViewController alloc] initWithNibName:@"ItemSelectViewController" 
                                                                                                         bundle:nil 
                                                                                                    withChoices:_alertOptions 
                                                                                                     andWithMsg:@""];
            alertSelectionOptions.delegate = self;
            alertSelectionOptions.selection = self.pickedAlarmOptions;//;
            alertSelectionOptions.bNav = YES;
            alertSelectionOptions.view.backgroundColor = [UIColor groupTableViewBackgroundColor];
            alertSelectionOptions.tag = TAG_SELECTVC_ALARM;
            [self.navigationController pushViewController:alertSelectionOptions
                                                 animated:YES];
            
            [alertSelectionOptions release];
            //[tableView scrollToRowAtIndexPath:indexPath atScrollPosition:UITableViewScrollPositionTop animated:YES];
            //self._activeTXT = self.txtBeforeOrAfer;
            //[self._activeTXT resignFirstResponder];
            break;
        }
        case 4:
        {
            NSMutableArray *_calsText =[[NSMutableArray alloc] init];
            int defaultCalendarIndex = -1;
            //EKCalendar *_defaultCal = [Shared getDefaultCalendar];
            for (EKCalendar *curCal in self._cals)
            {
                //if ([curCal isEqual:_defaultCal])
                //{
                //    defaultCalendarIndex = [self._cals indexOfObject:curCal];
                //}
                
                [_calsText addObject:[NSString stringWithFormat:@"%@ - %@", curCal.title, curCal.source.title]];
                NSLog(@"curCal=%@", curCal.description);
            }
            ItemSelectViewController *calendarSelection = [[ItemSelectViewController alloc] initWithNibName:@"ItemSelectViewController" 
                                                                                                         bundle:nil 
                                                                                                    withChoices:_calsText 
                                                                                                     andWithMsg:@""];
            //if (self.pickedCalendar==-1)
            //{
            //    calendarSelection.selection = defaultCalendarIndex;
            //}
            //else 
            //{
                calendarSelection.selection = self.pickedCalendar;
            //}
            calendarSelection.delegate = self;
            
            calendarSelection.tag = TAG_SELECTVC_CALENDAR;
            calendarSelection.bNav = YES;
            calendarSelection.view.backgroundColor = [UIColor groupTableViewBackgroundColor];
            
            [self.navigationController pushViewController:calendarSelection
                                                 animated:YES];
            [calendarSelection release];
            [_calsText release];
        }
        default:
            //return 1;
            break;
    }
    //cell.selected = NO;
    //[self._activeTXT resignFirstResponder];
    
   // [tableView scrollToRowAtIndexPath:indexPath atScrollPosition:UITableViewScrollPositionTop animated:YES];
}

-(void)editThisAsEvent:(id)sender
{
    [self.delegate editAsEvent:self];
}

-(int)getDefaultCalendarIndex
{
    self._cals = [Shared getCaledandar];
    
    int defaultCalendarIndex = -1;
    EKCalendar *_defaultCal = [Shared getDefaultCalendar];
    NSLog(@"Default_Cal_title=%@ total cal count = %i", _defaultCal.title, [self._cals count]);
    int i=0;
    for (EKCalendar *curCal in self._cals)
    {
        if ([curCal isEqual:_defaultCal])
        {
            defaultCalendarIndex = [self._cals indexOfObject:curCal];
            NSLog(@"curCal=%@", curCal.description);
            break;
        }
        
    }
    return defaultCalendarIndex;
}
-(void)datePicked:(DatePickerViewController *)controller:(NSDate *)date
{
    self.endDate = date;
    
    NSArray *indexPathArray = [[NSArray alloc] initWithObjects:[NSIndexPath indexPathForRow:1 inSection:2], nil];
    
    [self.prayerTimes beginUpdates];
    [self.prayerTimes reloadRowsAtIndexPaths:indexPathArray withRowAnimation:UITableViewRowAnimationNone];
    [self.prayerTimes endUpdates];
    [self.prayerTimes deselectRowAtIndexPath:[NSIndexPath indexPathForRow:1 inSection:2] animated:YES];
}
-(void)cancelled:(DatePickerViewController *)controller
{
    [self.prayerTimes deselectRowAtIndexPath:[NSIndexPath indexPathForRow:1 inSection:2] animated:YES];
}

- (BOOL)textFieldShouldBeginEditing:(UITextField *)textField
{
    
    
    /*UITableViewCell *cell = ( UITableViewCell *)[textField superview];
    NSIndexPath *indexPath = [self.prayerTimes indexPathForCell:cell];
    [self.prayerTimes scrollToRowAtIndexPath:indexPath 
                            atScrollPosition:UITableViewScrollPositionTop
                                    animated:YES];*/
    
    
    //[self textFieldDidEndEditing:textField];
    self._activeTextField = textField;
    return YES;
}

-(void)handleTxtChanges:(UITextField *)textField
{
    //self.btnDone.enabled = [[self.txtTitle.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]] length]>0;
    
    [self textFieldDidEndEditing:textField];
}

- (void)textFieldDidBeginEditing:(UITextField *)textField
{
    
    
    self._activeTextField = textField;
   // [self textFieldDidEndEditing:textField];
    
    //UITableViewCell *cell = [prayerTimes cellForRowAtIndexPath:indexPath];
    
    //UITableViewCell *cell = ( UITableViewCell *)[textField superview];
    //NSIndexPath *indexPath = [self.prayerTimes indexPathForCell:cell];
    //[self.prayerTimes setContentOffset:CGPointMake(0, indexPath.section * 80) animated:YES];
    //CGRect frame = self.prayerTimes.frame;
    //self.prayerTimes.frame = CGRectMake(frame.origin.x, frame.origin.y, frame.size.width, 460-216-44);
    
    //self.prayerTimes.tableFooterView = [[UIView alloc ] initWithFrame:CGRectMake(0, 0, self.prayerTimes.frame.size.width, self.prayerTimes.frame.size.height - (460-216-44))];
    //_shortMode = YES;
    /*
    NSIndexPath *indexPath = [self getIndexPathForTag:textField.tag];
    
    [self.prayerTimes scrollToRowAtIndexPath:indexPath 
                            atScrollPosition:UITableViewScrollPositionTop 
                                    animated:YES];*/
    
    

    
    
}// became first responder


- (BOOL)textFieldShouldEndEditing:(UITextField *)textField
{
    
    
    return YES;
    
}// return YES to allow editing to stop and to resign first responder status. NO to disallow the editing session to end
- (void)textFieldDidEndEditing:(UITextField *)textField
{
    self._activeTextField = textField;
    NSString *testString = textField.placeholder;
    
    if ([testString isEqualToString:@"Title"])
    {
        self.txtTitle = textField;
        self.txtTitle.text = textField.text;
        
        if (self.bEditMode && [self.txtTitle.text length]!=0)
        {
            self.curEvent.title = self.txtTitle.text;
            self.bEditMode = NO;
        }
        self._curStrTitle = self.txtTitle.text;
    }
    else if ([testString isEqualToString:@"Location"])
    {
        self.txtLocation =textField;
        self.txtLocation.text = textField.text;
        
        if (self.bEditMode && [self.txtLocation.text length]!=0)
        {
            self.curEvent.location = self.txtLocation.text;
            bEditMode = NO;
        }
        self._curStrLocation = self.txtLocation.text;
    }
    else if ([testString isEqualToString:@"Notes"])
    {
        self.txtvNote.text =textField.text;
        //self.txtLocation.text = textField.text;
        
        if (self.bEditMode && [self.txtvNote.text length]!=0)
        {
            self.curEvent.notes = self.txtvNote.text;
            bEditMode = NO;
        }
        self._curStrNote = self.txtvNote.text;
    }
    /*
    else if ([testString isEqualToString:@"Gap"])
    {
        self.txtGap = textField;
        self.txtGap.text = textField.text;
    }
    else if ([testString isEqualToString:@"Duration"])
    {
        self.txtDuration = textField;
        self.txtDuration.text = textField.text;
    }
    else if ([testString isEqualToString:@"Before"])
    {
        self.txtBeforeOrAfer = textField;
        self.txtBeforeOrAfer.text = textField.text;
    }*/
    /*
    NSIndexPath *indexPath = [self getIndexPathForTag:textField.tag];
    TextFieldCell *cell = (TextFieldCell *)[self.prayerTimes cellForRowAtIndexPath:indexPath];
    //NSIndexPath *indexPath = [self.prayerTimes indexPathForCell:cell];
    
    int section = indexPath.section;
    
    if (section==0)
    {
        if (indexPath.row==0)
        {
            self.txtTitle = cell.TextField;
        }
        else if (indexPath.row==1)
        {
            self.txtLocation =  cell.TextField;
        }
    }
    else if (section==2)
    {
        self.txtGap = cell.TextField;
    }
    else if (section==3)
    {
        self.txtDuration = cell.TextField;
    }
    else if (section==4)
    {
        
        self.txtBeforeOrAfer = cell.TextField;
    }*/
    //cell.textLabel.text = cell.TextField.text;
    //textField.text = @"";
    
    //[textField resignFirstResponder];
    
}// may be called if forced even if shouldEndEditing returns NO (e.g. view removed from window) or endEditing:YES called

- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string
{
    
    
}// return NO to not change text

- (BOOL)textFieldShouldClear:(UITextField *)textField
{
    self._activeTextField = textField;
    
}// called when clear button pressed. return NO to ignore (no notifications)
- (BOOL)textFieldShouldReturn:(UITextField *)textField
{
    //_shortMode = NO;
    //[textField resignFirstResponder];
    //CGRect frame = self.prayerTimes.frame;
    //self.prayerTimes.frame = CGRectMake(frame.origin.x, frame.origin.y, frame.size.width, 460-44);
    //self.prayerTimes.tableFooterView = [[UIView alloc ] initWithFrame:CGRectMake(0, 0, self.prayerTimes.frame.size.width, 44)];
    //self.prayerTimes.contentInset =  UIEdgeInsetsMake(0, 0, 0, 0);
    //[textField resignFirstResponder];
    return YES;
    
}// called when 'return' key pressed. return NO to ignore.


- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation
{
    // Return YES for supported orientations
    return (interfaceOrientation == UIInterfaceOrientationPortrait);
}

@end
