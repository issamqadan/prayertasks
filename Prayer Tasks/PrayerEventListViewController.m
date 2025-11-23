//
//  PrayerEventListViewController.m
//  Guided Cal
//
//  Created by Issam Qadan on 5/29/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import "PrayerEventListViewController.h"

@interface PrayerEventListViewController ()
-(void)configureCell:(UITableViewCell *)cell atIndexPath:(NSIndexPath *)indexPath;
-(void)displayPrayerViewMode:(NSString *)prayerViewMode;
-(void)animateInOut:(BOOL)start;
@end


@implementation PrayerEventListViewController

@synthesize _filterList, eventToEdit, theTableView, prayerEventTypes, delegate, topBar, bottomBar, btnDone, _prayerEventList;

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) 
    {
        // Custom initialization
    }
    return self;
}

-(id)initWithPrayerEventList:(NSMutableArray *)prayerEventList
{
    self = [self initWithNibName:@"PrayerEventListViewController" bundle:nil];
    if (self)
    {
        self._prayerEventList = prayerEventList;
        self._filterList = [[NSArray alloc] initWithArray:self._prayerEventList];
        
    }
    return self;
}

- (void)viewDidLoad
{
    [super viewDidLoad];
    // Do any additional setup after loading the view from its nib.
    self.prayerEventTypes.frame = CGRectMake(-5, [Shared getScreenHeight]+1, 330, 44);
    self.theTableView.rowHeight = 95.0f;
    self.bottomBar.tintColor = [Shared getTopBarColor];
    self.topBar.tintColor = [Shared getTopBarColor];
    self.prayerEventTypes.tintColor = [Shared getBGColor];
    self.theTableView.backgroundColor = [Shared getBGColor];
    self.view.backgroundColor = [Shared getBGColor];
    
    self.topBar.layer.masksToBounds = NO;
    //btn.layer.borderWidth = 1.0f;
    
    self.topBar.layer.shadowColor = [[UIColor alloc] initWithRed:0.9f green:0.9f blue:0.9 alpha:1.0f].CGColor;
    self.topBar.layer.shadowOpacity = 0.25;
    self.topBar.layer.shadowRadius = 10;
    self.topBar.layer.shadowOffset = CGSizeMake(0, 10.0f);
    
    [self displayPrayerViewMode:@"All"];
    
    
}

- (void)viewDidUnload
{
    [super viewDidUnload];
    // Release any retained subviews of the main view.
    // e.g. self.myOutlet = nil;
}

-(IBAction)createNew:(id)sender
{
    [self performSelector:@selector(invokeDelegateToCreateNewPrayerEvent:) 
               withObject:nil 
               afterDelay:0.5];
    
    [self animateInOut:NO];
    //[self performSelector:@selector(dismissLater) withObject:nil afterDelay:0.5];
    //[self dismissModalViewControllerAnimated:YES];
}

-(void)invokeDelegateToCreateNewPrayerEvent:(id)sender
{
    [self.delegate prayerEventListViewController:self createNewPrayerEvent:YES];
    
}

-(IBAction)tapDone:(id)sender
{
    [self animateInOut:NO];
    [self performSelector:@selector(dismissLater) withObject:nil afterDelay:0.5];
}

-(void)dismissLater
{
    [self dismissModalViewControllerAnimated:YES];
}

-(IBAction)filterByPrayerIndex:(id)sender
{
    UISegmentedControl *seg = sender;
    NSString *str = @"";
    
    if (seg.selectedSegmentIndex == 0)
    {
        self._filterList = [[NSArray alloc] initWithArray:self._prayerEventList];
        str = @"All";
    }
    else 
    {
        self._filterList = [self getPrayerEventsForPrayerIndex:seg.selectedSegmentIndex-1];
        str = [Shared getPrayerTitlesFullCaption:seg.selectedSegmentIndex-1 :NO];
    }
    [self.theTableView reloadData];
    
   
    
    [self displayPrayerViewMode:(seg.selectedSegmentIndex==0)?@"All":str];//[NSString stringWithFormat:@"%@ %@", [[Shared PrayerTimesLabelEnglish] objectAtIndex:seg.selectedSegmentIndex-1],[[Shared PrayerTimesLabelArabic] objectAtIndex:seg.selectedSegmentIndex-1]]];
    
}

- (void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
}

- (void)viewDidAppear:(BOOL)animated
{
    [super viewDidAppear:animated];
    
    /*self.prayerEventTypes.frame = CGRectMake(-5, 461, 330, 44);
    
    
    [UIView beginAnimations:@"ShowDPV" context:nil];
    [UIView setAnimationDuration:0.5];
    
    self.prayerEventTypes.frame = CGRectMake(-5, 417, 330, 44);    //[self.view addSubview:month.view];
    
    [UIView setAnimationCurve:UIViewAnimationCurveEaseOut];
    [UIView commitAnimations];*/
    [self animateInOut:YES];
}

-(void)animateInOut:(BOOL)start
{
    self.prayerEventTypes.frame = CGRectMake(-5, start?[Shared getScreenHeight]+1:[Shared getScreenHeight]-63, 330, 44);
    
    
    [UIView beginAnimations:@"ShowDPV" context:nil];
    [UIView setAnimationDuration:0.5];
    
    self.prayerEventTypes.frame = CGRectMake(-5, start?[Shared getScreenHeight]-63:[Shared getScreenHeight]+1, 330, 44);    //[self.view addSubview:month.view];
    
    [UIView setAnimationCurve:UIViewAnimationCurveEaseOut];
    [UIView commitAnimations];
    
}

-(void)displayPrayerViewMode:(NSString *)prayerViewMode
{
    self.topBar.topItem.title = prayerViewMode;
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

-(NSArray *)getPrayerEventsForPrayerIndex:(int)prayerIndex

{
    NSArray *arr = [[NSArray alloc] init];
    
    NSPredicate *_anyPred = [NSPredicate predicateWithFormat:[NSString stringWithFormat:@"prayerIndex==%i", prayerIndex]];
    
    arr = [self._prayerEventList filteredArrayUsingPredicate:_anyPred];
    return arr;
}

#pragma mark - Table view data source

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
    
    // Return the number of sections.
    /*if (prayerEventTypes.selectedSegmentIndex==0)
    {
        return 6;
    }
    else
    {
        return 1;
    }
     */
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    
    // Return the number of rows in the section.
    return [self._filterList count];

}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *CellIdentifier = @"Cell";
    
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    if (cell == nil) 
    {
        cell = [[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:CellIdentifier] autorelease];
        cell.backgroundColor = [Shared getBGDarkColor];
        cell.textLabel.textColor = [Shared getTXTColor];
        //cell.textLabel.numberOfLines = 3;   
    }
    
    //PrayerEvent *pe = [self._filterList objectAtIndex:indexPath.row];
    
    [self configureCell:cell atIndexPath:indexPath];
    
    
    /*if (self.prayerEventTypes.selectedSegmentIndex==0 || 
        (self.prayerEventTypes.selectedSegmentIndex!=0 && indexPath.section==pe.prayerIndex))
    {
        [self configureCell:cell atIndexPath:indexPath withEvent:_event andPrayerEvent:pe];
    }
     */
    
    //cell.detailTextLabel.
    
    // Configure the cell...
    
    return cell;
}

- (void)configureCell:(UITableViewCell *)cell atIndexPath:(NSIndexPath *)indexPath
{
    PrayerEvent *pe = [self._filterList objectAtIndex:indexPath.row];
    EKEvent *_event = [[Shared getEventStore] eventWithIdentifier:pe.eventId];
    
    NSString *dowStr = [Shared getDayOfTheWeekFromNSDate:_event.startDate];//[[Shared DaysOfTheWeek] objectAtIndex:[[_event.startDate dateAtStartOfDay] day]];
    NSString *str = [Shared getDateStringMedium:[_event.startDate dateAtStartOfDay]];
    
    
    cell.textLabel.text = _event.title;
    //[[Shared PrayerTimesLabelArabicEnglish] objectAtIndex:pe.prayerIndex]; //+(NSString *)getDayOfTheWeekFromNSDate:(NSDate *)inDate
    cell.detailTextLabel.text = [NSString stringWithFormat:@"%@ %@\n%@", dowStr, str, [Shared getPrayerEventString:pe]];
    cell.detailTextLabel.numberOfLines = 10;
    cell.accessoryView = [Shared getImageViewForPrayerEvent:_event.eventIdentifier];

    
    
    
    //cell.imageView.image = [UIImage imageNamed:[NSString stringWithFormat:@"icon_0%i.png", pe.prayerIndex]];
    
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

-(void)invokeDelegateToEditEvent:(id)sender
{
    EKEvent *event = sender;
    [self.delegate prayerEventListViewController:self 
                                 withPrayerEvent:event];
}

#pragma mark - Table view delegate

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    PrayerEvent *pe = [self._prayerEventList objectAtIndex:indexPath.row];
    EKEvent *event =[[Shared getEventStore] eventWithIdentifier:pe.eventId];
                     
    
    
    [self animateInOut:NO];
    [self performSelector:@selector(dismissLater) withObject:nil afterDelay:0.5];
    
    [self performSelector:@selector(invokeDelegateToEditEvent:) 
               withObject:event 
               afterDelay:0.5];
    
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
