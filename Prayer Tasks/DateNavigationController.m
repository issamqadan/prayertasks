//
//  DateNavigationController.m
//  Prayer Tasks
//
//  Created by Issam Qadan on 10/26/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//
#import "CalculationMethod.h"
#import "RootViewController.h"
#import "DateNavigationController.h"

@implementation DateNavigationController

@synthesize btnNext;// = __btnNext;
@synthesize btnPrev;// = __btnPrev;
@synthesize curDate;// = __curDate;
@synthesize delegate;
@synthesize hMonthsOfTheYear;
@synthesize hMonthsOfTheYearArabic;
@synthesize m_hijriDate;
@synthesize btnDateTypeToogle;


@synthesize curMyDate, daysOfTheWeek, monthsOfTheYear;// = __curMyDate;

-(void) dealloc
{
    [hMonthsOfTheYear release];
    [btnNext release];
    [btnPrev release];
    [curDate release];
    [curMyDate release];
    [monthsOfTheYear release];
    [m_hijriDate release];
    [btnDateTypeToogle release];
    [hMonthsOfTheYearArabic release];
    
    [super dealloc];
}

-(void)viewDidUnload
{
    btnPrev = nil;
    btnNext = nil;
    
    [super viewDidUnload];
}


- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) {
        // Custom initialization
    }
    return self;
}

- (void)didReceiveMemoryWarning
{
    // Releases the view if it doesn't have a superview.
    [super didReceiveMemoryWarning];
    
    // Release any cached data, images, etc that aren't in use.
}

-(void)awakeFromNib
{
}

#pragma mark - View lifecycle

- (void)viewDidLoad
{
    [super viewDidLoad];
    
    self.curDate = [NSDate date];
    
    /*self.view.backgroundColor =  [[UIColor alloc] initWithRed:0.9 
                                                        green:0.45 
                                                         blue:0.0 
                                                        alpha:1.0];*/
    
    self.daysOfTheWeek = [[NSArray alloc]initWithObjects: @"Sunday", @"Monday", @"Tuesday", @"Wednesday", @"Thursday", @"Friday", @"Saturday",nil];
    self.monthsOfTheYear = [[NSArray alloc]initWithObjects: @"Jan", @"Feb", @"Mar", @"Apr", @"May", @"Jun", @"Jul",@"Aug", @"Sep", @"Oct", @"Nov", @"Dec", nil];
    self.hMonthsOfTheYearArabic = [[NSArray alloc] initWithArray:[[Shared getHijriMonthsArabic] componentsSeparatedByString:@":"]]; 
    self.hMonthsOfTheYear = [[NSArray alloc] initWithArray:[[Shared getHijriMonthsEnglish] componentsSeparatedByString:@":"]];//[[NSArray alloc] initWithObjects:@"Muharam", @"Safr", @"RabiAwal", @"RabiThani", @"JamadAwal", @"JamadThani", @"Rajb", @"Shaban", @"Ramadan", @"Shawal", @"ThilQada", @"ThulHija",nil];
    
    self.m_hijriDate = [Shared convertGeorgianToHijr:self.curDate];
    
    UIImageView *imgV = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"DateNavigatorBG.png"]];
    imgV.tag=1985;
    /*[[UIColor alloc] initWithRed:0.9 
                                                   green:0.45 
                                                    blue:0.0 
                                                   alpha:1.0];*/
    imgV.backgroundColor =[Shared getTopBarColor];/*[[UIColor alloc] initWithRed:0.40
                                                 //green:0.22
                                                  //blue:0.11
                                                 //alpha:1.0f];//[[UIColor alloc] initWithRed:0.5 green:0.2 blue:0.2 alpha:1.0f];*/
    
     //[_colors release];
    [self.view addSubview:imgV];
    //[imgV sendSubviewToBack:self.view];
    [imgV release];
    //self.view.backgroundColor = [UIColor colorWithPatternImage:[UIImage imageNamed:@"DateNavBG.png"]];
    SavedSettings *settings = [Shared getSettings];
    [settings setBHijriSupport:YES];
    //[Shared getSettings].bHijriSupport=YES;
    [settings saveSettings];
    //  *** Hijri Date Feature ***
    if (settings.bHijriSupport)
    {
        if (self.btnDateTypeToogle.tag==0)
        {
            self.btnDateTypeToogle.tag=1;
        }
        else
        {
            self.btnDateTypeToogle.tag=self.btnDateTypeToogle.tag==1?2:1;
        }
        self.btnDateTypeToogle = [[UIButton alloc] initWithFrame:CGRectMake(100.0f, 0.0f, 200.0f, self.view.frame.size.height)];
        [self.btnDateTypeToogle addTarget:self action:@selector(toggleDateType:) forControlEvents:UIControlEventTouchUpInside];
        [self.view addSubview:self.btnDateTypeToogle];
    }
    
    UILabel *dateLbl = [[UILabel alloc] initWithFrame:CGRectMake(130, 0, 170, self.view.frame.size.height)];
    dateLbl.text =[self getDateLabel];
    dateLbl.textAlignment = UITextAlignmentRight;
    dateLbl.textColor = [[UIColor alloc] initWithRed:0.95 
                                                green:0.94 
                                                 blue:0.85 
                                                alpha:0.75];
    dateLbl.shadowColor = [UIColor lightGrayColor];
    dateLbl.backgroundColor = [UIColor clearColor];
    dateLbl.font = [UIFont fontWithName:@"Helvetica-Bold" size:20.0f];//[UIFont boldSystemFontOfSize:22];
    dateLbl.tag = 111;
    dateLbl.numberOfLines=3;
    dateLbl.lineBreakMode = UILineBreakModeWordWrap;
    dateLbl.contentMode = UIViewContentModeCenter;
    
    UILabel *dayLabel = [[UILabel alloc] initWithFrame:CGRectMake(20, 0, 130, self.view.frame.size.height)];
    
    dayLabel.textColor = [[UIColor alloc] initWithRed:0.95 
                                               green:0.94 
                                                blue:0.85 
                                               alpha:0.75];
    dayLabel.shadowColor = [UIColor lightGrayColor];
    dayLabel.backgroundColor = [UIColor clearColor];
    dayLabel.font = [UIFont fontWithName:@"Helvetica-Bold" size:20.0f];//[UIFont boldSystemFontOfSize:22];
    dayLabel.contentMode = UIViewContentModeCenter;
    
    dayLabel.tag = 992;
    dayLabel.textAlignment = UITextAlignmentLeft;
    dayLabel.text = [self.daysOfTheWeek objectAtIndex:self.curDate.weekday-1];
    
    [self.view addSubview:dayLabel];
    [self.view addSubview:dateLbl];
    [dateLbl release];
    [dayLabel release];
    
    self.btnNext = [[UIButton alloc] initWithFrame:CGRectMake(280, 05, 45, 40)];
    self.btnPrev = [[UIButton alloc] initWithFrame:CGRectMake(0, 05, 45, 40)];
    
    
    
    //self.btnPrev.backgroundColor = [UIColor whiteColor];
    //self.btnNext.backgroundColor = [UIColor whiteColor];
    
    self.btnNext.tag = 2;
    self.btnPrev.tag = 1;
    [self.btnNext addTarget:self action:@selector(changeDate:) forControlEvents:UIControlEventTouchUpInside];
    [self.btnPrev addTarget:self action:@selector(changeDate:) forControlEvents:UIControlEventTouchUpInside];
    
    
    
    [self.view addSubview:self.btnNext];
    [self.view addSubview:self.btnPrev];
    
    /*NSArray *_colors = [[NSArray alloc] initWithObjects:(id)[[[UIColor alloc] initWithRed:0.9 green:0.45 blue:0.0 alpha:0.75] CGColor], 
                        (id)[[[UIColor alloc] initWithRed:0.8 green:0.40 blue:0.0 alpha:0.75] CGColor],
                        (id)[[[UIColor alloc] initWithRed:0.7 green:0.35 blue:0.2 alpha:0.5] CGColor],
                        (id)[[[UIColor alloc] initWithRed:0.6 green:0.60 blue:0.50 alpha:0.5] CGColor], nil];*/
    
    /*NSArray *_colors = [[NSArray alloc] initWithObjects:(id)[[[UIColor alloc] initWithRed:0.3 green:0.3 blue:0.3 alpha:0.5] CGColor], 
                        (id)[[[UIColor alloc] initWithRed:0.4 green:0.3 blue:0.3 alpha:0.75] CGColor],
                        (id)[[[UIColor alloc] initWithRed:0.5 green:0.25 blue:0.1 alpha:0.5] CGColor],
                        (id)[[[UIColor alloc] initWithRed:0.6 green:0.3 blue:0.0 alpha:0.5] CGColor], nil];
    
    [self.view.layer insertSublayer:[CalculationMethod getGradient:self.view.frame :_colors :0.15f :self.view.layer.cornerRadius] atIndex:1]; */
    
    // Do any additional setup after loading the view from its nib.
}

-(void)toggleDateType:(id)sender
{
    UIButton *btn = sender;
    
    btn.tag=btn.tag==2?1:2;
    
    UILabel *lbl = (UILabel *)[self.view viewWithTag:111];
    UIImageView *imgV = (UIImageView *)[self.view viewWithTag:1985];
    
    imgV.backgroundColor =btn.tag==1?
                [Shared getTopBarColor]:
                [[UIColor alloc] initWithRed:0.12f green:0.25f blue:0.12f alpha:1.0f];
    
    NSLog(@"current font.size=%1.2f font.name=%@", lbl.font.pointSize, lbl.font.fontName);
    lbl.font = [UIFont fontWithName:@"Helvetica-Bold" size:btn.tag==1?20.0f:16.0f];
    
    lbl.text=[self getDateLabel];
}

-(NSString *)getDayLabel
{
    int dayOfWeekIndex = self.curDate.weekday-1;
    ///NSLog(@"Day of the week index = %i", dayOfWeekIndex);
    return  [NSString stringWithFormat:@"%@", [self.daysOfTheWeek objectAtIndex:dayOfWeekIndex]];
}

-(NSString *)getDateLabel
{
    if (self.btnDateTypeToogle.tag==1 || self.btnDateTypeToogle.tag==0)
    {
        return  [NSString stringWithFormat:@"%@ %i %i", [self.monthsOfTheYear objectAtIndex:self.curDate.month-1], self.curDate.day, self.curDate.year];
    }
    else if (self.btnDateTypeToogle.tag==2)
    {
        return [Shared getDateLabelHijri:self.curDate];//[self getDateLabelHijri];
    }
    else
    {
        return @"error!";
        
    }
    //int dayOfWeekIndex = self.curDate.weekday-1;
    //NSLog(@"Day of the week index = %i", dayOfWeekIndex);
    //
}

-(NSString *)getDateLabelHijri
{
    //int dayOfWeekIndex = self.curDate.weekday-1;
    //NSLog(@"Day of the week index = %i", dayOfWeekIndex);
    self.m_hijriDate = [Shared convertGeorgianToHijr:self.curDate];
    return  [NSString stringWithFormat:@"%@ %i %i", [self.hMonthsOfTheYear objectAtIndex:[[self.m_hijriDate objectAtIndex:1] intValue]-1],
             [[self.m_hijriDate objectAtIndex:0] intValue], [[self.m_hijriDate objectAtIndex:2] intValue]];
}

-(IBAction)tapToScroll:(id)sender
{
    RootViewController *rv = (RootViewController *)[Shared getRootViewController];
    if (rv._calView.selectedSegmentIndex!=1) return;
    
    UIButton *btn = sender;
    btn.tag=btn.tag==0?1:0;
    
    [self.delegate tap:btn.tag];
}

-(void)moveNext
{
    [self changeDate:self.btnNext];
}

-(void)gotoDate:(NSDate *)newDate
{
    if ([[self.curDate dateAtStartOfDay] isEqualToDate:[newDate dateAtStartOfDay]]) return;
    BOOL isBefore = [self.curDate isLaterThanDate:newDate];
    self.curDate = newDate;
    [Shared setActiveDate:self.curDate];
    
    if (isBefore)
        [self.delegate moveToPrevDay:self withNewDate:[self.curDate dateAtStartOfDay]];
    else
        [self.delegate moveToNextDay:self withNewDate:[self.curDate dateAtStartOfDay]];
    
    [self updateDateLabels];

}

-(void)movePrevious
{
    [self changeDate:self.btnPrev];
}

-(void)changeDate:(id)sender
{
    //return;
    UIButton *btn = sender;
   // NSDate *newDate = self.curDate;
    
    MyDate *myNewDate = [[MyDate alloc] initWithDate:self.curDate];
    
    if (btn.tag == 1) // prev
    {
        [myNewDate gotoPreviousDay];
        [self.delegate moveToPrevDay:self withNewDate:[myNewDate.curDate dateAtStartOfDay]];
        
    }
    else if (btn.tag==2) // next
    {
        [myNewDate gotoNextDay];
        [self.delegate moveToNextDay:self withNewDate:[myNewDate.curDate dateAtStartOfDay]];
    }
    else // nothing
    {
        
    }
    self.curDate = myNewDate.curDate;
    
    [self updateDateLabels];
    
}

-(void)updateDateLabels
{
    UILabel *lbl = (UILabel *)[self.view viewWithTag:111];
    lbl.text = [Shared isSplashMode]?@"": [self getDateLabel];
    
    UILabel *lbl1 = (UILabel *)[self.view viewWithTag:992];
    lbl1.text = [Shared isSplashMode]?@"": [self getDayLabel];
    
}

+(DateNavigationController *)insertDateNav:(id)target:(NSDate *)curDate
{
    DateNavigationController *dateNav = [[DateNavigationController alloc] 
                                         initWithNibName:@"DateNavigationController" 
                                         bundle:nil];
    
    /*dateNav.view.backgroundColor =  [[UIColor alloc] initWithRed:0.10 
                                                           green:0.05 
                                                            blue:0.74 
                                                           alpha:1.0];*/
    
    dateNav.view.frame = CGRectMake(0, 
                                    0, 
                                    320, 
                                    50);
    dateNav.view.tag = 112;
    
    dateNav.curDate = curDate;//[NSDate date];
    dateNav.delegate = target;
   
    return  dateNav;
}


- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation
{
    // Return YES for supported orientations
    return (interfaceOrientation == UIInterfaceOrientationPortrait);
}

@end
