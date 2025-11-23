//
//  PrayerTimeViewController.m
//  Prayer Tasks
//
//  Created by Issam S Qadan on 9/20/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "PrayerTimeViewController.h"
#import "Calculation.h"
#import "CalculationMethod.h"
#import "MyTime.h"
#import "MyDate.h"
#import "Location.h"
#import "Prayer.h"
#import "RootViewController.h"

@interface PrayerTimeViewController ()
- (void)configureCell:(UITableViewCell *)cell atIndexPath:(NSIndexPath *)indexPath;
@end

@implementation PrayerTimeViewController

@synthesize activeSavedSettings, _country, prayerTable, lblCity, lblTodayDate, locationManager, prayerTimes, prayerLabel, prayerLabelA, bg;

-(void)dealloc
{
    [activeSavedSettings release]; 
    [_country release]; 
    [prayerTable release];  
    [lblCity release]; 
    [lblTodayDate release];  
    [locationManager release];  
    [prayerTimes release];  
    [prayerLabel release];  
    [prayerLabelA release];
    [bg release];
    
    [super dealloc];
}

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) 
    {
        self.prayerLabel = [Shared PrayerTimesLabelEnglish];//[[NSMutableArray alloc] initWithObjects:@"Dawn", @"Sunrise", @"Noon", @"Afternoon", @"Sunset", @"Night", nil];//@"Fajr", @"Shuruq", @"Thuhur", @"Asr", @"Maghrib", @"Isha", nil];
        
        self.prayerLabelA = [Shared PrayerTimesLabelArabic];//[[NSMutableArray alloc] initWithObjects:@"الفجر", @"الشروق", @"الظهر", @"العصر", @"المغرب", @"العشاء", nil];
        _activeColor = [UIColor blackColor];
        // Custom initialization
    }
    return self;
}

+(UITableView *)getPrayerTimesTV:(NSMutableArray *)prayerTimes
{
   PrayerTimeViewController *_ptvc = [[PrayerTimeViewController alloc] initWithNibName:@"PrayerTimeViewController" 
                                               bundle:nil];
    _ptvc.prayerTimes = prayerTimes;
    
    return _ptvc.prayerTable;
}

- (void)didReceiveMemoryWarning
{
    // Releases the view if it doesn't have a superview.
    [super didReceiveMemoryWarning];
    
    // Release any cached data, images, etc that aren't in use.
}

#pragma mark - View lifecycle

-(void)calcPrayers
{
    _curprayer = [[MyTime alloc] initWithNSDate:[NSDate date]];
    //NSString *tmpStr = self.lblTodayDate.text;
    self.lblTodayDate.text = @"Calculating ...";
    
    
    //[self.locationManager startUpdatingLocation];
    //MyDate *curDate = [[MyDate alloc] initWithDay:20 andWithMonth:9 andWithYear:2011];
    
    MyDate *curDate = [[MyDate alloc] initWithDate:[NSDate date]];
    
    float timezoneValue;
    
    [NSTimeZone resetSystemTimeZone];
    timezoneValue = ((float)[[NSTimeZone systemTimeZone] secondsFromGMT])/3600;
    
    /*
    if (bIsDLS) 
        timezoneValue--;
     */
    
    Location *loc = [[Location alloc] initName:self.lblCity.text 
                                  WithLatitude:self.locationManager.location.coordinate.latitude 
                                  andLongitude:self.locationManager.location.coordinate.longitude 
                                   andtimeZone:timezoneValue 
                                     andHeight:self.locationManager.location.altitude];
    
    NSLog(@"Country code = %@", self._country);
    
    int iCMethod = [CalculationMethod getCalMethodIndexWithCountryCode:self._country];
    
    
    //NSMutableArray *cms = [CalculationMethod getCalculationMethods];
 
    /*Calculation *calc = [[Calculation alloc] initWithLocation:loc 
                                     andWithCalculationMethod:[cms objectAtIndex:1] 
                                                andWithMadhab:1
                                                andWithMyDate:curDate 
                                        andWithDaylightSaving:NO];
    
    prayerTimes = calc.prayerTimesArray;*/
    //self.lblTodayDate.text =[curDate toString];
    
    Prayer *curPrayer = [[Prayer alloc] initWithLocation:loc andWithMyDate:[NSDate date] andWithMathhab:1 andWithCalcMethod:iCMethod andWithDLS:NO];
    
    prayerTimes = curPrayer.times;
}

-(void)pressedBackBtn:(id)sender
{
    [self.navigationController popToRootViewControllerAnimated:YES];
}

-(void)initView
{
    
}

- (void)viewDidLoad
{
    [super viewDidLoad];
    
    //self.title = @"Prayer times";
    //self.parentViewController.title = @"Back";
    
    //RootViewController *rootViewController = (RootViewController *)[self.navigationController topViewController];
    //prayerTimes = rootViewController.prayerPeriodVC.pf.prayer.times;
    
    
    //self.lblCity.text = [NSString stringWithFormat:@"%@, %@\n%@", city, state, country]
    
    
    //UIBarButtonItem *backButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemAction target:self action:@selector(pressedBackBtn:)];
	//self.navigationItem.leftBarButtonItem = backButton;
	//[backButton release];
    
    //[self.view addSubview: self.prayerTable];
    // Do any additional setup after loading the view from its nib.
    
    //self.view.backgroundColor = [[UIColor alloc] initWithRed:0.05f green:0.06f blue:0.07f alpha:1.0f];
    //self.view.backgroundColor = [UIColor colorWithPatternImage:[UIImage imageNamed:@"mainbg.png"]];
    
    /*self.locationManager = [[CLLocationManager alloc] init];
    self.locationManager.distanceFilter = kCLDistanceFilterNone; // whenever we move
    self.locationManager.desiredAccuracy = kCLLocationAccuracyNearestTenMeters; // 100 m
    self.locationManager.delegate = self;
    [self.locationManager startUpdatingLocation];
    */
    
    //self.prayerTable.backgroundColor = [[UIColor alloc] initWithRed:0.1f green:0.12f blue:0.13f alpha:0.5f];
    
    /*self.view.layer.cornerRadius = 10.0f;
    self.view.layer.borderColor = [[UIColor lightGrayColor] CGColor];
    self.view.layer.borderWidth = 2.0f;
    
    self.prayerTable.layer.cornerRadius = 10.0f;*/
    
    
    
    self.bg.image = [UIImage imageNamed:@"prayerMenuTexture.png"];
    
    self.prayerTable.rowHeight = 46.0f;
    self.prayerTable.separatorStyle = UITableViewCellSeparatorStyleSingleLine;
    self.prayerTable.separatorColor =[UIColor lightGrayColor];// [[UIColor alloc] initWithRed:0.55 green:0.35 blue:0.13 alpha:0.25f];
    
    //[[UIColor alloc] initWithRed:0.3f green:0.35f blue:0.40f alpha:1.0f];
    //self.prayerTable.backgroundColor = [UIColor clearColor];//[[UIColor alloc] initWithRed:0.1f green:0.125f blue:0.15f alpha:1.0f];
    
        
    //[self calcPrayers];
    //self.prayerTable.tableHeaderView.backgroundColor = [UIColor clearColor];
    //self.prayerTable.tableFooterView.backgroundColor = [UIColor clearColor];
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
    NSString *state = [myPlacemark.addressDictionary objectForKey:(NSString*) kABPersonAddressStateKey];
    NSString *country = [myPlacemark.addressDictionary objectForKey:(NSString*) kABPersonAddressCountryKey];
    
    self._country = [myPlacemark.addressDictionary objectForKey:(NSString*) kABPersonAddressCountryCodeKey];;
    
	NSLog(@"%@",city);
    self.lblCity.text = [NSString stringWithFormat:@"%@, %@\n%@", city, state, country];
    [self.locationManager stopUpdatingLocation];
    [self calcPrayers];
    [self.prayerTable reloadData];
}

// this delegate is called when the reversegeocoder fails to find a placemark
- (void)reverseGeocoder:(MKReverseGeocoder *)geocoder didFailWithError:(NSError *)error
{
    NSLog(@"reverseGeocoder:%@ didFailWithError:%@", geocoder, error);
}


- (void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
}

- (void)viewDidAppear:(BOOL)animated
{
    //[self.navigationController hidesBottomBarWhenPushed ];
    self.navigationController.toolbar.frame = CGRectMake(0, 436, 320, 44);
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

- (void)configureCell:(UITableViewCell *)cell atIndexPath:(NSIndexPath *)indexPath
{
    NSArray *prayerTitles = [[Shared getPrayerTitles:indexPath.row :NO] componentsSeparatedByString:@":"];
    MyTime *prayer = [self.prayerTimes objectAtIndex:indexPath.row];
    UILabel *lbl = (UILabel *)[cell viewWithTag:123];
    UILabel *lbla = (UILabel *)[cell viewWithTag:223];
    
    if ([prayerTitles count]==2)
    {    
        lbl.text = [prayerTitles objectAtIndex:0];//[NSString stringWithFormat:@" %@",[self.prayerLabel objectAtIndex:indexPath.row]];
        lbl.font = [UIFont fontWithName:@"Helvetica" size:18.0f];
        
        lbla.text =[prayerTitles objectAtIndex:1];// [NSString stringWithFormat:@"%@",[self.prayerLabelA objectAtIndex:indexPath.row]];
        lbla.font = [UIFont fontWithName:@"Helvetica" size:18.0f];
        
    }
    else 
    {
        lbl.frame = CGRectMake(lbl.frame.origin.x, -22.5, lbl.frame.size.width, lbl.frame.size.width);
        lbl.text = [prayerTitles objectAtIndex:0];
    }
    
    
    cell.textLabel.textAlignment = UITextAlignmentRight;
    cell.textLabel.text = prayer==nil?@"       ...":[NSString stringWithFormat:@"        %@", [prayer toString]];
    cell.textLabel.font = [UIFont fontWithName:@"Helvetica-Bold" size:32.0f];
    
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    
    cell.textLabel.textColor = [[UIColor alloc] initWithRed:0.15f green:0.15f blue:0.15f alpha:1.0f];
    _curprayer = [[MyTime alloc] initWithNSDate:[NSDate date]];
    
    MyTime *nextPrayer = nil;
    
    if (indexPath.row<5)
    {
        nextPrayer = [self.prayerTimes objectAtIndex:indexPath.row+1];
    }
    
    
    // lets highlight the current prayer
    BOOL currentTimePassedCalculatedPrayer = _curprayer.hour * 60 + _curprayer.minute >=prayer.hour * 60 + prayer.minute;
    BOOL currentTimeBeforeNextPrayer = indexPath.row ==5 || (_curprayer.hour * 60 + _curprayer.minute < nextPrayer.hour * 60 + nextPrayer.minute);
    
    if (currentTimePassedCalculatedPrayer && currentTimeBeforeNextPrayer)
    {
        cell.backgroundColor = [UIColor whiteColor];
        UIColor *_highlighColor = [[UIColor alloc] initWithRed:0.5f green:0.25f blue:0.0f alpha:1.0f];
        
        cell.textLabel.textColor = _highlighColor;
        lbla.textColor = _highlighColor;
        lbl.textColor = _highlighColor;
        cell.textLabel.shadowColor = [[UIColor alloc] initWithRed:0.2f green:0.1f blue:0.0f alpha:1.0f];
        cell.backgroundColor = [UIColor whiteColor];
    }
    
    cell.imageView.image = [UIImage imageNamed:[NSString stringWithFormat:@"icon_0%i.png", indexPath.row]];
}


#pragma mark - Table view data source

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
//#warning Potentially incomplete method implementation.
    // Return the number of sections.
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
//#warning Incomplete method implementation.
    // Return the number of rows in the section.
    return 6;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *CellIdentifier = @"Cell";
    
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    if (cell == nil) 
    {
        cell = [[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:CellIdentifier] autorelease];
        
        //cell.backgroundColor = [[UIColor alloc] initWithRed:0.1f green:0.12f blue:0.13f alpha:1.9f];
        cell.layer.borderWidth = 0;
        
        UILabel *lblEng = [[UILabel alloc] initWithFrame:CGRectMake(35, -10, 90, 40)];
        lblEng.tag=123;
        lblEng.font = [UIFont fontWithName:@"Helvetica-Bold" size:16.0f];
        lblEng.textColor = [[UIColor alloc] initWithRed:0.4 green:0.4 blue:0.5 alpha:1.0f];
        lblEng.backgroundColor = [UIColor clearColor];
        lblEng.textAlignment = UITextAlignmentCenter;
        [cell bringSubviewToFront:lblEng];
        [cell addSubview:lblEng];
        
        UILabel *lblArb = [[UILabel alloc] initWithFrame:CGRectMake(35, 10, 90, 40)];
        lblArb.tag=223;
        lblArb.font = [UIFont fontWithName:@"Helvetica-Bold" size:16.0f];
        lblArb.textColor = [[UIColor alloc] initWithRed:0.4 green:0.5 blue:0.4 alpha:1.0f];
        lblArb.backgroundColor = [UIColor clearColor];
        lblArb.textAlignment = UITextAlignmentCenter;
        [cell bringSubviewToFront:lblArb];
        [cell addSubview:lblArb];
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

- (void)touchesEnded:(NSSet *)touches withEvent:(UIEvent *)event
{
    [self.view removeFromSuperview];
}

#pragma mark - Table view delegate

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    // [self.locationManager startUpdatingLocation];
   /* if (_activeColor == [UIColor whiteColor])
    {
        _activeColor = [UIColor blackColor];
    }
    else
    {
        _activeColor = [UIColor whiteColor];
    }*/
    //[self calcPrayers];
    //[self.locationManager startUpdatingLocation];
    //[self.prayerTable reloadData];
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
