//
//  PrayerPickerViewController.m
//  Guided Cal
//
//  Created by Issam Qadan on 12/29/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import "PrayerPickerViewController.h"
#import "Prayer_TasksAppDelegate.h"
#import "MyTime.h"

@implementation PrayerPickerViewController

@synthesize topBar, _seletedRow, _durationView, _durationHoursLabel, _durationMinLabel, hoursCap, minCap, durationPickerView, beforeAfterList, segBeforeOrAfter, _pickerGapLebel, _pf, _prayerTimes, _gapsAmount, _beforeOrAfterList, prayerPicker, navController, ppTableView, datePicker, delegate, _pickedDate,  _prayerIndex, _duration,  _gapValue, _beforeOrAfter;

-(void)dealloc
{
    [self.topBar release]; 
    [self._seletedRow release]; 
    [self._durationView release]; 
    [self._durationHoursLabel release]; 
    [self._durationMinLabel release]; 
    [self.hoursCap release]; 
    [self.minCap release]; 
    [self.durationPickerView release]; 
    [self.beforeAfterList release]; 
    [self.segBeforeOrAfter release]; 
    [self._pickerGapLebel release]; 
    [self._pf release]; 
    [self._prayerTimes release]; 
    [self._gapsAmount release]; 
    [self._beforeOrAfterList release]; 
    [self.prayerPicker release]; 
    [self.navController release]; 
    [self.ppTableView release]; 
    [self.datePicker release]; 
    [self._pickedDate release];
    
    [super dealloc];
}

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) {
        // Custom initialization
    }
    return self;
}

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil withPickedDate:(NSDate *)inDate
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) 
    {
        self._seletedRow = [NSIndexPath indexPathForRow:0 inSection:0];
        self._pickedDate = inDate;
        
        self._gapsAmount = [[NSMutableArray alloc] initWithObjects:@"0", @"5", @"10", @"15", @"20", @"25", @"30", @"35", @"40", @"45", @"50", 
                            @"55", @"60", @"65", @"70", @"75", @"80", @"85", @"90", @"95", @"100", @"105", @"110", @"115", @"120", nil];
        self._beforeOrAfterList = [[NSMutableArray alloc] initWithObjects:@">", @"=", @"<", nil];
        self.beforeAfterList = [[NSArray alloc] initWithObjects:@"Before", @"After", nil];
       
        NSMutableArray *temp = [[NSMutableArray alloc] init];
        
        for (int i=0; i<=12;i++)
        {
            [temp addObject:[NSString stringWithFormat:@"%i", i]];
        }
        
        self.hoursCap = [[NSArray alloc] initWithArray:temp];
        [temp release];
        
        temp = [[NSMutableArray alloc] init];
        for (int i=0; i<60;i++)
        {
            [temp addObject:[NSString stringWithFormat:@"%i", i]];
        }
        self.minCap = [[NSArray alloc] initWithArray:temp];
        [temp release];

        // Custom initialization
    }
    return self;
}

-(IBAction)pressDone:(id)sender
{
    self._beforeOrAfter = self.segBeforeOrAfter.selectedSegmentIndex;//==0?0:1;
    [self.delegate prayerIsPicked:self withPrayerIndex:self._prayerIndex andWithDate:self._pickedDate andWithDuration:self._duration andWithGAP:self._gapValue andWithBeforeOrAfter:self._beforeOrAfter];
    
   // [self dismissModalViewControllerAnimated:YES];
    [self.navigationController popViewControllerAnimated:YES];
    
}
-(IBAction)pressCancel:(id)sender
{
    //[self dismissModalViewControllerAnimated:YES];
    [self.delegate prayerPickerCancelled:self];
    [self.navigationController popViewControllerAnimated:YES];
}

-(IBAction)pickedDate:(id)sender
{
    self._pickedDate = [self.datePicker.date dateAtStartOfDay];
    
    UITableViewCell *cell= [self.ppTableView cellForRowAtIndexPath:[NSIndexPath indexPathForRow:0 inSection:0]];
    cell.detailTextLabel.text =  [NSString stringWithFormat:@"%@ %@", self._pickedDate.weekdayStr, [self getDateString:self._pickedDate]];//[self getDateString:self.datePicker.date];//[NSString stringWithFormat:@"Picked Date: %@", self.datePicker.date];
    
    
    [self._pf calculateWithDate:self._pickedDate];
    self._prayerTimes = self._pf.prayerTimes;
    
    [self.ppTableView selectRowAtIndexPath:self._seletedRow  animated:NO scrollPosition:UITableViewScrollPositionNone];
    
    if (self.prayerPicker!=nil)
    {
        [self.prayerPicker reloadComponent:1];
    }
}

- (void)didReceiveMemoryWarning
{
    // Releases the view if it doesn't have a superview.
    [super didReceiveMemoryWarning];
    
    // Release any cached data, images, etc that aren't in use.
}

#pragma mark - View lifecycle

-(void)handleBeforeOrAfter:(id)sender
{
    self._pickerGapLebel.text = [NSString stringWithFormat:@"mins %@", [self.beforeAfterList  objectAtIndex:self.segBeforeOrAfter.selectedSegmentIndex]];
    
    [self.ppTableView reloadData];
    [self.ppTableView selectRowAtIndexPath:self._seletedRow  animated:NO scrollPosition:UITableViewScrollPositionNone];
}

- (void)viewDidLoad
{
    [super viewDidLoad];
    
    //self.navigationController = self.navController;
    
    self.topBar.tintColor = [Shared getCommonColor];
    
    self.datePicker.date = [self._pickedDate dateAtStartOfDay];
    self.datePicker.minimumDate = [[NSDate date] dateAtStartOfDay];
    
    self.segBeforeOrAfter = [[UISegmentedControl alloc] initWithItems: self.beforeAfterList];
    self.segBeforeOrAfter.segmentedControlStyle = UISegmentedControlStylePlain;
    self.segBeforeOrAfter.selectedSegmentIndex = self._beforeOrAfter;
    [self.segBeforeOrAfter addTarget:self action:@selector(handleBeforeOrAfter:) forControlEvents:UIControlEventValueChanged];
    
    
    self._pf = [[PrayerFactory alloc] initWithDate:self._pickedDate];
    
    SavedSettings *_settings = [[SavedSettings alloc] init];
    [_settings loadSettings];
    [self._pf calculateWithSavedLocation:_settings];
    [_settings release];
    
    [self._pf calculateWithDate:self._pickedDate];
    self._prayerTimes = _pf.prayerTimes;
    
    NSLog(@"_selectedRow=%i", _seletedRow.row);
    [self.ppTableView selectRowAtIndexPath:self._seletedRow  animated:NO scrollPosition:UITableViewScrollPositionNone];
    if (self._seletedRow.row==0)
    {
        [self presentDatePicker:YES];
    }
    
    // Do any additional setup after loading the view from its nib.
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

-(void)itemSelected:(ItemSelectViewController *)itemSelectViewController withItemIndexSelected:(int)selectedIndex
{
    itemSelectViewController.curCell.textLabel.text = [NSString stringWithFormat:@"Prayer selected %@", [itemSelectViewController.choices objectAtIndex:selectedIndex]];
    self._prayerIndex = selectedIndex;
}
-(void)itemSelectionCancelled:(ItemSelectViewController *)itemSelectViewController
{
    
}

#pragma mark - Table view data source

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    if (indexPath.row==1)
        return 54;
    else
        return 44;
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
    
    // Return the number of sections.
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    
    // Return the number of rows in the section.
    return 4;
}

-(NSString *)getDateString:(NSDate *)inDate
{
    NSDateFormatter *dateFormatter = [[[NSDateFormatter alloc] init] autorelease];
    [dateFormatter setDateStyle:NSDateFormatterLongStyle];
    
    return [dateFormatter stringFromDate:inDate];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *CellIdentifier = @"Cell";
    
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    if (cell == nil) 
    {
        cell = [[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:CellIdentifier] autorelease];
        if (indexPath.row==1)
        {
            cell.accessoryView = self.segBeforeOrAfter;
        }
    }
        // Configure the cell...
    
    switch (indexPath.row) 
    {
        case 0:
            
            //NSString *strDate = [dateFormatStr stringFromDate:d];  
            cell.textLabel.text = @"Date";
            cell.detailTextLabel.text = [NSString stringWithFormat:@"%@ %@", self._pickedDate.weekdayStr, [self getDateString:self._pickedDate]];
            break;
            
        case 1:
            cell.textLabel.text = @"When";
            cell.selectionStyle = UITableViewCellSelectionStyleNone;
            
            //[cell setEditing:NO];
            //cell.detailTextLabel.text = @"Before";
            break;
            
        case 2:
        {
            NSArray *prayerTitle = [[Shared getPrayerTitles:self._prayerIndex
                                                           :NO] componentsSeparatedByString:@":"];
            NSString *prayerCap = [prayerTitle objectAtIndex:0];
            if ([prayerTitle count]==2) 
            {
                prayerCap = [NSString stringWithFormat:@"%@ %@", prayerCap, [prayerTitle objectAtIndex:1]];
            }
           
            cell.textLabel.text = @"Prayer";
            cell.detailTextLabel.text = [NSString stringWithFormat:@"%i mins %@ %@",
                                         self._gapValue, [self.beforeAfterList objectAtIndex:self.segBeforeOrAfter.selectedSegmentIndex], prayerCap];//@"5 mins before Thuhr";
            break;
        }
            
        case 3:
            cell.textLabel.text = @"Duration";
            cell.detailTextLabel.text = [NSString stringWithFormat:@"%i minutes", self._duration];
            break;
            
        default:
            break;
    }

    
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

- (Prayer_TasksAppDelegate *)appDelegate
{
	return (Prayer_TasksAppDelegate *)[[UIApplication sharedApplication] delegate];
}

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
    
    //if (indexPath.row == self._seletedRow.row) return;
    if ([indexPath isEqual:self._seletedRow]) return;
    
    __bDateSelected = NO;
    
    ItemSelectViewController *prayerTimesItems = nil;
    
    //Prayer_TasksAppDelegate *appDelg = [self appDelegate];
    
    switch (indexPath.row) 
    {
        case 0:
            __bDateSelected = YES;
            [self performSelector:@selector(presentDatePicker) withObject:nil afterDelay:0.25f];
            [self performSelector:@selector(dismissPrayerPickerView) withObject:nil afterDelay:0.1f];
            [self performSelector:@selector(dismissDurationPickerView) withObject:nil afterDelay:0.1f];
            
            break;
            
        case 1:
            [self.ppTableView selectRowAtIndexPath:self._seletedRow  
                                          animated:NO 
                                    
                                    scrollPosition:UITableViewScrollPositionNone];
            break;
        case 2:
            /*prayerTimesItems = [[ItemSelectViewController alloc] initWithNibName:@"ItemSelectViewController" bundle:nil withChoices:[[NSMutableArray alloc] initWithObjects:@"Fajr", @"Shuruq", @"Thuhr", @"Asr", @"Maghrib", @"Isha", nil] andWithMsg:@"Pick any of the prayer"];
            prayerTimesItems.delegate = self;
            prayerTimesItems.curCell = [tableView cellForRowAtIndexPath:indexPath];
            prayerTimesItems.view.backgroundColor = [UIColor lightGrayColor];
            
            [self presentModalViewController:prayerTimesItems animated:YES];
            //self.window.rootViewController = self.navigationController;
            //appDelg.window.rootViewController = self.navController;
            //self.view.window.rootViewController = self.navController;
            //[self.navController pushViewController:prayerTimesItems animated:YES];
            [prayerTimesItems release];*/
            [self performSelector:@selector(presentPrayerPickerView) withObject:nil afterDelay:0.25f];
            [self performSelector:@selector(dismissDatePicker) withObject:nil afterDelay:0.1f];
            [self performSelector:@selector(dismissDurationPickerView) withObject:nil afterDelay:0.1f];
             [self performSelector:@selector(pickeSelectedPrayer) withObject:nil afterDelay:0.25f];
            break;
        case 3:
            [self performSelector:@selector(presentDurationPickerView) withObject:nil afterDelay:0.25f];
            [self performSelector:@selector(dismissDatePicker) withObject:nil afterDelay:0.1f];
            [self performSelector:@selector(dismissPrayerPickerView) withObject:nil afterDelay:0.1f];
            [self performSelector:@selector(pickDurationInPicker) withObject:nil afterDelay:0.25f];
            break;
            
        default:
            break;
    }
    self._seletedRow = indexPath;
}

-(void)presentDurationPickerView
{
    if (self.durationPickerView ==nil)
    {
        self.durationPickerView = [[UIPickerView alloc] init];
        self.durationPickerView.delegate = self;
        self.durationPickerView.dataSource = self;
        
        self.durationPickerView.tag = 9124;
        self.durationPickerView.showsSelectionIndicator = YES;
        
        self._durationHoursLabel = [[[UILabel alloc] initWithFrame:CGRectMake(100, 93, 100, 30)] autorelease];
        self._durationHoursLabel.text = @"hours";
        self._durationHoursLabel.font = [UIFont boldSystemFontOfSize:20];
        self._durationHoursLabel.backgroundColor = [UIColor clearColor];
        self._durationHoursLabel.shadowColor = [UIColor whiteColor];
        self._durationHoursLabel.shadowOffset = CGSizeMake (0,1);
        
        self._durationMinLabel = [[[UILabel alloc] initWithFrame:CGRectMake(200, 93, 100, 30)] autorelease];
        self._durationMinLabel.text = @"mins";
        self._durationMinLabel.font = [UIFont boldSystemFontOfSize:20];
        self._durationMinLabel.backgroundColor = [UIColor clearColor];
        self._durationMinLabel.shadowColor = [UIColor whiteColor];
        self._durationMinLabel.shadowOffset = CGSizeMake (0,1);
        
       // self._durationView = [[UIView alloc] initWithFrame:CGRectMake(50, 93, 220, 30)];
                              
        //[self._durationView addSubview:self._durationHoursLabel];
        //[self._durationView addSubview:self._durationMinLabel];
    }
    
    self.durationPickerView.frame = CGRectMake(0, [Shared getScreenHeight], 320.0f, self.durationPickerView.frame.size.height);
    
    if ([self.durationPickerView superview] != self.view)
    {
        [self.view addSubview:self.durationPickerView];
    }
    
    [UIView beginAnimations:nil context:nil];
    [UIView setAnimationDuration:0.25];
    
    self.durationPickerView.frame = CGRectMake(0, [Shared getScreenHeight] - (self.durationPickerView.frame.size.height + 20), 320.0f, self.durationPickerView.frame.size.height);
    
    [UIView setAnimationCurve:UIViewAnimationCurveEaseIn];
    [UIView commitAnimations];
}

-(void)dismissDurationPickerView
{
    [UIView beginAnimations:nil context:nil];
    [UIView setAnimationDuration:0.25];
    
    self.durationPickerView.frame = CGRectMake(0, [Shared getScreenHeight], 320.0f, self.durationPickerView.frame.size.height);
    
    [UIView setAnimationCurve:UIViewAnimationCurveEaseIn];
    [UIView commitAnimations];
    
    [self performSelector:@selector(removeDurationPickerView) withObject:nil afterDelay:0.25];
}

-(void)removeDurationPickerView
{
    [self.durationPickerView removeFromSuperview];
}

-(void)presentPrayerPickerView
{
    //PrayerFactory *_pf = [[PrayerFactory alloc] initWithDate:self._pickedDate];
    [self._pf getPrayerTimes:self._pickedDate];
    self._prayerTimes = self._pf.prayerTimes;
    
    if (self.prayerPicker == nil)
    {
        self.prayerPicker = [[UIPickerView alloc] init];
        self.prayerPicker.delegate = self;
        self.prayerPicker.dataSource = self;
    
        self.prayerPicker.tag= 9123;
        self.prayerPicker.showsSelectionIndicator = YES;
        
        self._pickerGapLebel = [[[UILabel alloc] initWithFrame:CGRectMake(50, 93, 120, 30)] autorelease];
        self._pickerGapLebel.text = [NSString stringWithFormat:@"mins %@", [self.beforeAfterList  objectAtIndex:self.segBeforeOrAfter.selectedSegmentIndex]];
        self._pickerGapLebel.font = [UIFont boldSystemFontOfSize:20];
        self._pickerGapLebel.backgroundColor = [UIColor clearColor];
        self._pickerGapLebel.shadowColor = [UIColor whiteColor];
        self._pickerGapLebel.shadowOffset = CGSizeMake (0,1);
        //[self.prayerPicker addSubview:self._pickerGapLebel]; 
        //[self.prayerPicker bringSubviewToFront:self._pickerGapLebel];
        
    }
    
    self.prayerPicker.frame = CGRectMake(0, [Shared getScreenHeight], 320.0f, self.prayerPicker.frame.size.height);
    
    if ([self.prayerPicker superview] != self.view)
    {
        [self.view addSubview:self.prayerPicker];
    }
    
    //[self.prayerPicker reloadComponent:1];

    [UIView beginAnimations:nil context:nil];
    [UIView setAnimationDuration:0.25];
    
    self.prayerPicker.frame = CGRectMake(0, [Shared getScreenHeight] - (self.prayerPicker.frame.size.height + 20), 320.0f, self.prayerPicker.frame.size.height);
    
    [UIView setAnimationCurve:UIViewAnimationCurveEaseIn];
    [UIView commitAnimations];
}

-(void)dismissPrayerPickerView
{
    [UIView beginAnimations:nil context:nil];
    [UIView setAnimationDuration:0.25];
    
    self.prayerPicker.frame = CGRectMake(0, 800, 320.0f, self.prayerPicker.frame.size.height);
    
    [UIView setAnimationCurve:UIViewAnimationCurveEaseIn];
    [UIView commitAnimations];
    
    [self performSelector:@selector(removePrayerPicker) withObject:nil afterDelay:0.25];
}

-(void)presentDatePicker
{
    [self presentDatePicker:NO];
}

-(void)presentDatePicker:(BOOL)DontAnimate
{
    [self.view addSubview:self.datePicker];
    
    if (DontAnimate)
    {
        self.datePicker.frame = CGRectMake(0, [Shared getScreenHeight] - (self.datePicker.frame.size.height + 20), 320.0f, self.datePicker.frame.size.height);
    }
    else
    {
        self.datePicker.frame = CGRectMake(0, 800, 320.0f, self.datePicker.frame.size.height);
        
        [UIView beginAnimations:nil context:nil];
        [UIView setAnimationDuration:0.25];
        
        self.datePicker.frame = CGRectMake(0, [Shared getScreenHeight] - (self.datePicker.frame.size.height + 20), 320.0f, self.datePicker.frame.size.height);
        
        [UIView setAnimationCurve:UIViewAnimationCurveEaseIn];
        [UIView commitAnimations];
    }
}

-(void)dismissDatePicker
{
    [UIView beginAnimations:nil context:nil];
    [UIView setAnimationDuration:0.25];
    
    self.datePicker.frame = CGRectMake(0, 800, 320.0f, self.datePicker.frame.size.height);
    
    [UIView setAnimationCurve:UIViewAnimationCurveEaseIn];
    [UIView commitAnimations];
    
    [self performSelector:@selector(removeDatePickerView) withObject:nil afterDelay:0.25];    
}

-(void)removePrayerPicker
{
    [self.prayerPicker removeFromSuperview];
}

-(void)removeDatePickerView
{
    [self.datePicker removeFromSuperview];
}

-(void)pickeSelectedPrayer
{
    int iGapIndex = [self._gapsAmount indexOfObject:[NSString stringWithFormat:@"%i", self._gapValue]];
    [self.prayerPicker selectRow:iGapIndex inComponent:0 animated:YES];
    [self.prayerPicker selectRow:self._prayerIndex inComponent:1 animated:YES];
}

-(void)pickDurationInPicker
{
    int hours = (int)(self._duration / 60);
    int minutes = self._duration % 60;
    
    [self.durationPickerView selectRow:[self.hoursCap indexOfObject:[NSString stringWithFormat:@"%i", hours]] inComponent:0 animated:YES];
    [self.durationPickerView selectRow:[self.minCap indexOfObject:[NSString stringWithFormat:@"%i", minutes]] inComponent:1 animated:YES];
    
    NSLog(@"Hours = %i minutes = %i", hours, minutes);
}


// returns the number of 'columns' to display.
- (NSInteger)numberOfComponentsInPickerView:(UIPickerView *)pickerView
{
    return 2;
}

// returns the # of rows in each component..
- (NSInteger)pickerView:(UIPickerView *)pickerView numberOfRowsInComponent:(NSInteger)component
{
    switch (component) 
    {
        //case 0:
        //    return [self._beforeOrAfterList count];
        case 0:
            if (pickerView.tag==9123)
                return [self._gapsAmount count];
            else if (pickerView.tag==9124)
                return [self.hoursCap count];
            
            
        case 1:
            if (pickerView.tag==9123)
                return 6;
            else if (pickerView.tag==9124)
                return [self.minCap count];
            
        default:
            return 1;
    }
}

// returns width of column and height of row for each component. 
- (CGFloat)pickerView:(UIPickerView *)pickerView widthForComponent:(NSInteger)component
{
    switch (component) 
    {
        //case 0:
        //    return 80.0f;
        case 0:
            return pickerView.tag==9123?160.0f:100.0f;
        case 1:
            return pickerView.tag==9123?140.0f:100.0f;
        default:
            return 100.0f;
    }
    
}
- (CGFloat)pickerView:(UIPickerView *)pickerView rowHeightForComponent:(NSInteger)component
{
    return 50;
}

// these methods return either a plain UIString, or a view (e.g UILabel) to display the row for the component.
// for the view versions, we cache any hidden and thus unused views and pass them back for reuse. 
// If you return back a different object, the old one will be released. the view will be centered in the row rect  
/*- (NSString *)pickerView:(UIPickerView *)pickerView titleForRow:(NSInteger)row forComponent:(NSInteger)component
{

    MyTime *_prayerTime = nil;//[self._prayerTimes objectAtIndex:row];
    
    switch (component) 
    {
        case 0:
            return [self._beforeOrAfterList objectAtIndex:row];
        case 1:
            return [self._gapsAmount objectAtIndex:row];
        case 2:
            _prayerTime = [self._prayerTimes objectAtIndex:row];
            NSLog(@"Prayer times %@ %@", [self._pf.prayerLabel objectAtIndex:row],[_prayerTime toString:NO]);
            return [NSString stringWithFormat:@"%@ %@", [self._pf.prayerLabel objectAtIndex:row],[_prayerTime toString:NO]];
        default:
            return @" ";
    }

}*/

- (UIView *)pickerView:(UIPickerView *)pickerView viewForRow:(NSInteger)row forComponent:(NSInteger)component reusingView:(UIView *)view
{
    /*if (component == 0)
    {
        UILabel *_beforeLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, 75, 90)] ;
        _beforeLabel.textAlignment = UITextAlignmentCenter;
        _beforeLabel.text = [self._beforeOrAfterList objectAtIndex:row];
        _beforeLabel.backgroundColor = [UIColor clearColor];
        _beforeLabel.font = [UIFont boldSystemFontOfSize:26.0f];
        
        return _beforeLabel;
    }*/
    
    int pTag = pickerView.tag;
    
    switch (pTag) 
    {
        case 9123: // prayer picker
        {
            if (component==0)
            {
                if ([self._pickerGapLebel superview ]!=pickerView    )
                {
                    [pickerView insertSubview:self._pickerGapLebel aboveSubview:[pickerView.subviews objectAtIndex:5]];
                }
                
                UILabel *_gap = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, 160, 50)];
                _gap.textAlignment = UITextAlignmentLeft;
                _gap.text = [NSString stringWithFormat:@" %@", [self._gapsAmount objectAtIndex:row]];
                _gap.backgroundColor = [UIColor clearColor];
                _gap.font = [UIFont boldSystemFontOfSize:20.0f];
                
                return _gap;
            }
            else if (component == 1)
            {
                NSArray *prayerTitle = [[Shared getPrayerTitles:row
                                                               :NO] componentsSeparatedByString:@":"];
                NSString *prayerCap = [prayerTitle objectAtIndex:0];
                if ([prayerTitle count]==2) 
                {
                    prayerCap = [NSString stringWithFormat:@"%@ %@", prayerCap, [prayerTitle objectAtIndex:1]];
                }

                
                UILabel *_prayerLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, 140, 20)];
                _prayerLabel.textAlignment = UITextAlignmentCenter;
                _prayerLabel.text = prayerCap;//[NSString stringWithFormat:@"%@  %@", [self._pf.prayerLabelA objectAtIndex:row], [self._pf.prayerLabel objectAtIndex:row]];
                _prayerLabel.backgroundColor = [UIColor clearColor];
                _prayerLabel.textColor = [[UIColor alloc] initWithRed:0.15 green:0.0 blue:0.0 alpha:1.0f];
                //_prayerLabel.backgroundColor = [UIColor lightGrayColor];
                _prayerLabel.font = [UIFont boldSystemFontOfSize:16.0f];
                
                UILabel *_prayerTime = [[UILabel alloc] initWithFrame:CGRectMake(0, 20, 140, 30)];
                _prayerTime.textAlignment = UITextAlignmentCenter;
                _prayerTime.text = [[self._prayerTimes objectAtIndex:row] toString];
                _prayerTime.backgroundColor = [UIColor clearColor];
                _prayerTime.textColor = [UIColor blackColor];
                _prayerTime.font = [UIFont boldSystemFontOfSize:20.0f];
                
                UIView *_lblView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 150, 50)];
                _lblView.backgroundColor = [UIColor clearColor];
                // _lblView.layer.borderWidth = 0.5f;
                // _lblView.layer.borderColor = [[UIColor lightGrayColor] CGColor];
                [_lblView addSubview:_prayerLabel];
                [_lblView addSubview:_prayerTime];
                
                [_prayerTime release];
                [_prayerLabel release];
                
                return _lblView;
            }
            else
            {
                return nil;
            }

            break;
        }
        
        case 9124: // duration picker
        {
            if (component==0)
            {
                if ([self._durationHoursLabel superview ]!=pickerView)
                {
                    [pickerView insertSubview:self._durationHoursLabel aboveSubview:[pickerView.subviews objectAtIndex:5]];
                }
                
                UILabel *_hoursLbl = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, 100, 50)];
                _hoursLbl.textAlignment = UITextAlignmentLeft;
                _hoursLbl.text = [NSString stringWithFormat:@"  %@", [self.hoursCap objectAtIndex:row]];
                _hoursLbl.backgroundColor = [UIColor clearColor];
                _hoursLbl.font = [UIFont boldSystemFontOfSize:20.0f];
                
                return _hoursLbl;
            }
            else if (component == 1)
            {
                if ([self._durationMinLabel superview ]!=pickerView)
                {
                    [pickerView insertSubview:self._durationMinLabel aboveSubview:[pickerView.subviews objectAtIndex:10]];
                }
                
                UILabel *_minsLbl = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, 100, 50)];
                _minsLbl.textAlignment = UITextAlignmentLeft;
                _minsLbl.text = [NSString stringWithFormat:@"  %@", [self.minCap objectAtIndex:row]];
                _minsLbl.backgroundColor = [UIColor clearColor];
                _minsLbl.font = [UIFont boldSystemFontOfSize:20.0f];
                
                return  _minsLbl;
            }
            else
            {
                return nil;
            }

            
            break;
        }
            
        default:
            break;
    }
    return nil;
}

- (void)pickerView:(UIPickerView *)pickerView didSelectRow:(NSInteger)row inComponent:(NSInteger)component
{
    int min=0;
    int hours = 0;
    if (pickerView.tag==9123)
    {
        if (component==0)
        {
            self._gapValue = [[self._gapsAmount objectAtIndex:row] intValue];
        }
        else if (component==1)
        {
            self._prayerIndex = row;
        }
    }
    else if (pickerView.tag==9124)
    {
        if (component==0)
        {
            if (row==0 && [[self.minCap objectAtIndex:[pickerView selectedRowInComponent:1]] intValue]==0)
                [pickerView selectRow:1 inComponent:1 animated:YES];
            min = [[self.minCap objectAtIndex:[pickerView selectedRowInComponent:1]] intValue];
            hours= [[self.hoursCap objectAtIndex:row] intValue];
        }
        else if(component==1)
        {
            min = [[self.minCap objectAtIndex:row] intValue];
            hours = [[self.hoursCap objectAtIndex:[pickerView selectedRowInComponent:0]] intValue];
        }
        self._duration = (hours * 60) + min; 
                              
    }
    [self.ppTableView reloadData];
    [self.ppTableView selectRowAtIndexPath:self._seletedRow  animated:NO scrollPosition:UITableViewScrollPositionNone];
        
}


@end
