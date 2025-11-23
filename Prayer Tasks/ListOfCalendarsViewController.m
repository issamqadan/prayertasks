//
//  ListOfCalendarsViewController.m
//  Prayer Tasks
//
//  Created by Issam Qadan on 11/13/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import "ListOfCalendarsViewController.h"
#import "MonthViewController.h"

@implementation ListOfCalendarsViewController
@synthesize navItem, navBar, curEventStore, cals, calListTableView, selCals, yesNoCals, delegate;
@synthesize strSelectedCalendars;// = __strSelectedCalendars;
@synthesize strSavedSelectedCalendars;// __strSavedSelectedCalendars;
@synthesize bCalendarListIsDirty;// = __bCalendarListIsDirty;

-(void)dealloc
{
    [self.navItem release];
    [self.navBar release];
    [self.curEventStore release];
    [self.cals release];
    [self.calListTableView release];
    [self.selCals release];
    [self.yesNoCals release];
    
    [super dealloc];
}

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) 
    {
        // Custom initialization
    }
    return self;
}
 
-(id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil andWithEventStore:(EKEventStore *)evenStore
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self)
    {
        _cals = [[Dfetch alloc] initWithLibraryName:@"Calendars"];
        
        self.curEventStore = evenStore;
        //;
        self.cals = [[NSMutableArray alloc] initWithArray:[self.curEventStore calendars]];
        
        //NSLog(@"self.cals count = %i self.selCals count=%i", [self.cals count], [self.selCals count]);
        
        self.calListTableView.delegate = self;
        self.calListTableView.dataSource = self;
        
        self.selCals = [[NSMutableArray alloc] init];
        self.yesNoCals = [[NSMutableArray alloc] initWithCapacity:[self.cals count]];        
        
        self.bCalendarListIsDirty = NO;
        [self setCurCalsState];
       
       // [self.calListTableView reloadData];
        
    }
    return self;
}

-(void)setCurCalsState
{
        
    
    [self.yesNoCals removeAllObjects];
    
    //if (self.selCals == nil)// || [self.selCals count]<[self.cals count])
    //{
        //[self.selCals removeAllObjects];
    
    for (EKCalendar *curCal in self.cals)
    {
        //BOOL curCalSel = curCal.isSubscribed;
        
        //NSString * boolString = curCalSel ? @"YES" : @"NO";
        
        [self.yesNoCals addObject:@"YES"];
        //[self.yesNoCals replaceObjectAtIndex:[self.cals indexOfObject:curCal ] withObject:@"YES"];
    }
    
    NSArray *savedSelectedCal = [[Shared getSettings] getCalendars];
    if (savedSelectedCal==nil)
    {
        NSLog(@"NULL Cal");
        return;
    }
    
    self.selCals = [NSMutableArray arrayWithArray:savedSelectedCal];

    
    //}
    //else // let's figure out what's selected
    self.strSelectedCalendars=@"";
    self.strSavedSelectedCalendars=@"";
    
    
    
    if (self.selCals!=nil)
    {
        for (EKCalendar *curCal in self.cals)
        {
            NSString *str = curCal.calendarIdentifier;
            NSString *foundStr = [Shared searchInArrayWithPred:self.selCals:[NSString stringWithFormat:@"SELF beginswith[c] '%@'",str]];
            //NSString *foundStr = [Shared searchInArrayWithPred:self.selCals:[NSString stringWithFormat:@"SELF == '%@'",str]];
            if ([foundStr isEqualToString:str])
            {
                //[self.selCals addObject:@"YES"];
                [self.yesNoCals replaceObjectAtIndex:[self.cals indexOfObject:curCal ] withObject:@"YES"];
                self.strSelectedCalendars = [NSString stringWithFormat:@"%@1",self.strSelectedCalendars];
            }
            else
            {
                //[self.selCals addObject:@"NO"];
                [self.yesNoCals replaceObjectAtIndex:[self.cals indexOfObject:curCal ] withObject:@"NO"];
                self.strSelectedCalendars = [NSString stringWithFormat:@"%@0",self.strSelectedCalendars];
            }
            //[self.selCals addObject:@"YES"];
        }
    }
    
    self.strSavedSelectedCalendars = self.strSelectedCalendars;
    NSLog(@"Before=%@ After=%@", self.strSelectedCalendars, self.strSavedSelectedCalendars);
    NSLog(@"self.cals count = %i self.selCals count=%i", [self.cals count], [self.selCals count]);
}

-(void)saveSelectedCalendars
{
    NSString *calsStr=@"";
    for (EKCalendar *curCal in self.cals)
    {
        int curIndex = [self.cals indexOfObject:curCal];
        NSString *str = [self.yesNoCals objectAtIndex:curIndex];//[self.selCals objectAtIndex:curIndex];
        
        if ([str boolValue]==YES)
        {
            if ([calsStr length]!=0)
            {
                calsStr = [NSString stringWithFormat:@"%@,", calsStr];
                //[calsStr stringByAppendingFormat:@","];
            }
            calsStr = [NSString stringWithFormat:@"%@%@", calsStr, curCal.calendarIdentifier];
            //[calsStr stringByAppendingFormat:curCal.calendarIdentifier];
        }
    }
    NSArray *_selCals = nil;
    if ([calsStr length]==0)
    {
        _selCals = [[NSArray alloc] initWithObjects:@"0", nil];
        
    }
    else 
    {
        _selCals = [calsStr componentsSeparatedByString:@","];
    }
    
    NSLog(@"*** cals=%@ count=%i", calsStr, [_selCals count]);
    [[Shared getSettings] saveCalendars:_selCals];
}

- (NSComparisonResult)compare:(EKCalendar *)calEntry1 :(EKCalendar *)calEntry2
{
    return [calEntry1.source.title compare:calEntry2.source.title];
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

    //[self.navBar setBackgroundImage:[UIImage imageNamed:@"TopBarBG.png"] forBarMetrics:UIBarMetricsDefault];
    self.navItem.title = @"Calendars";
    
    self.navBar.tintColor = [Shared getCommonColor];
    
    // Uncomment the following line to preserve selection between presentations.
    // self.clearsSelectionOnViewWillAppear = NO;
    
    // Uncomment the following line to display an Edit button in the navigation bar for this view controller.
    // self.navigationItem.rightBarButtonItem = self.editButtonItem;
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

-(IBAction)pressDone:(id)sender
{
    NSLog(@"Before=%@ After=%@", self.strSelectedCalendars, self.strSavedSelectedCalendars);
    self.bCalendarListIsDirty = ![self.strSelectedCalendars isEqualToString:self.strSavedSelectedCalendars];
    if (self.bCalendarListIsDirty)
    {
        [self.delegate calendarItemSelected:self];
    }
    else 
    {
        [self.delegate calendarSelectionDidNotChange:self];
        
    }
    [self dismissModalViewControllerAnimated:YES];
}

-(IBAction)pressCancel:(id)sender
{
    [self dismissModalViewControllerAnimated:YES];
}

#pragma mark - Table view data source

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
#warning Potentially incomplete method implementation.
    // Return the number of sections.
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
#warning Incomplete method implementation.
    // Return the number of rows in the section.
    return [self.cals count];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *CellIdentifier = @"Cell";
    
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    if (cell == nil) 
    {
        cell = [[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:CellIdentifier] autorelease];
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
        //cell.editingAccessoryType = UITableViewCellAccessoryCheckmark;
    }
    
    EKCalendar *curCal = [self.cals objectAtIndex:indexPath.row];
    NSLog(@"curCal.description=%@",curCal.description);
    cell.textLabel.text = curCal.title;//[NSString stringWithFormat:@"%@", curCal.description];/
    //cell.textLabel.backgroundColor =[[UIColor alloc] initWithCGColor:curCal.CGColor]; 
    UIImage *img= [UIImage imageNamed:@"CalColor.png"];
    
    NSString *boolString  = [self.yesNoCals objectAtIndex:indexPath.row];
    //BOOL boolCalSel = curCal.isSubscribed;//[boolString isEqualToString:@"YES"]?YES:NO;
    
    cell.accessoryType =[boolString boolValue]?UITableViewCellAccessoryCheckmark:UITableViewCellAccessoryNone; 
    //UIImageView *imgView = [[UIImageView alloc] initWithImage:img];
    
    //NSString *MobileMe = curCal.source.sourceType == EKSourceTypeLocal?@"Local":@"Not Local";
    cell.imageView.image = img;
    cell.imageView.backgroundColor = [[UIColor alloc] initWithCGColor:curCal.CGColor];
    cell.detailTextLabel.text = [NSString stringWithFormat:@"%@", curCal.source.title ];//], curCal.type, curCal.source.sourceType, MobileMe];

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
    UITableViewCell *cell = [tableView cellForRowAtIndexPath:indexPath];
    cell.accessoryType = cell.accessoryType==UITableViewCellAccessoryCheckmark ? UITableViewCellAccessoryNone:UITableViewCellAccessoryCheckmark;
    NSString *str = [self.yesNoCals objectAtIndex:indexPath.row];
    str = [str isEqualToString:@"YES"]?@"NO":@"YES";
    [self.yesNoCals replaceObjectAtIndex:indexPath.row withObject:str];
    NSRange curRange = NSMakeRange(indexPath.row,1);
    NSString *newStr=[str isEqualToString:@"YES"]?@"1":@"0";
    NSLog(@"Before=%@ After=%@",self.strSelectedCalendars, self.strSavedSelectedCalendars);
    self.strSavedSelectedCalendars = [self.strSelectedCalendars stringByReplacingCharactersInRange:curRange 
                                                                                  withString:newStr];
    
    //[[Shared getSettings] saveCalendars:self.selCals];
    [tableView reloadData];
    [self saveSelectedCalendars];
    
        /*EKCalendar *curCal = [self.cals objectAtIndex:indexPath.row];
    //curCal.isSubscribed = YES;
    UITableViewCell *cell = [tableView cellForRowAtIndexPath:indexPath];
    cell.accessoryType = cell.accessoryType==UITableViewCellAccessoryCheckmark ? UITableViewCellAccessoryNone:UITableViewCellAccessoryCheckmark;
    */
    // Navigation logic may go here. Create and push another view controller.
    /*
     <#DetailViewController#> *detailViewController = [[<#DetailViewController#> alloc] initWithNibName:@"<#Nib name#>" bundle:nil];
     // ...
     // Pass the selected object to the new view controller.
     [self.navigationController pushViewController:detailViewController animated:YES];
     [detailViewController release];
     */
}


@end
