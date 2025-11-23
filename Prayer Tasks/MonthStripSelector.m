//
//  MonthStripSelector.m
//  Guided Cal
//
//  Created by Issam Qadan on 11/25/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import "MonthStripSelector.h"
#import "MyDate.h"
#import "CalculationMethod.h"

static float ROUND_CORNER = 7.5f;
static float FONTSIZE_PICKED=18.0f;
static float FONTSIZE_UNPICKED=14.0f;

//#define TEXT_COLOR [[UIColor alloc] initWithRed:0.95 green:0.94 blue:0.85 alpha:0.75]
#define TEXT_COLOR [[UIColor alloc] initWithRed:0.5 green:0.4 blue:0.3 alpha:0.75f]
#define PICKED_TEXT_COLOR [[UIColor alloc] initWithRed:0.90f green:0.85f blue:0.80f alpha:1.0f]
//#define PICKED_TEXT_COLOR [[UIColor alloc] initWithRed:0.9 green:0.75 blue:0.6 alpha:0.75]

@implementation MonthStripSelector
@synthesize  _notPickedMonthColor, _pickedMonthColor, dateList, _monthNames, dateScroller, pickedDate, monthList, curDate, delegate;

-(void)dealloc
{

    [self.dateList release]; 
    [self._monthNames release]; 
    [self.dateScroller release]; 
    [self.pickedDate release]; 
    [self.monthList release]; 
    [self.curDate release];
    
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

// load the view nib and initialize the curDate property and initialize the date strip
- (id)initWithCurDate:(NSDate *)inDate
{
    if (self = [super initWithNibName:@"MonthStripSelector" bundle:nil])
    {
		self.curDate = inDate;
        /*self._monthNames = [[NSArray alloc] initWithObjects: @"January", @"February", @"March", @"April", @"May", @"June", @"July", @"August", @"September", @"October", @"November", @"December", nil];*/
        
        self._monthNames = [[NSArray alloc] initWithObjects: @"Jan", @"Feb", @"Mar", @"Apr", @"May", @"Jun", @"Jul", @"Aug", @"Sep", @"Oct", @"Nov", @"Dec", nil];
        
        self._notPickedMonthColor = [[UIColor alloc] initWithRed:0.25 green:0.125 blue:0.0 alpha:1.0];//[[UIColor alloc] initWithRed:0.25f green:0.125f blue:0.0f alpha:1.0f];
        
        _pickedMonthBorderColor = [[UIColor alloc] initWithRed:0.4f green:0.2f blue:0.0f alpha:1.0f];
        //_pickedMonthColor = [[UIColor alloc] initWithRed:0.75 green:0.75 blue:0.75 alpha:1.0];//[[UIColor alloc] initWithRed:0.9 green:0.9 blue:0.9 alpha:1.0];//[UIColor darkGrayColor];//[UIColor viewFlipsideBackgroundColor];// [[UIColor alloc] initWithRed:0.1 green:0.00 blue:0.0 alpha:1.0f];
        
    }
	return self;
	
}

- (void)viewDidLoad
{
    [super viewDidLoad];
    [self initializeDateStrip];
    // Do any additional setup after loading the view from its nib.
    
    self.dateScroller.pagingEnabled = NO;
    self.dateScroller.contentSize = CGSizeMake((75 * 25), 40.0f);
    self.dateScroller.showsHorizontalScrollIndicator = NO;
    self.dateScroller.showsVerticalScrollIndicator = NO;
    self.dateScroller.scrollsToTop = NO;
    // self.dateScroller.
    
    //self.dateScroller.backgroundColor = [UIColor clearColor];
	
	//self.dateScroller.layer.borderColor = [[UIColor blackColor] CGColor];
	//self.dateScroller.layer.borderWidth =	1.0f;
	//self.dateScroller.layer.cornerRadius = 5.0f;
    
    /*UIImageView *line = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"lightline.png"]];
     line.frame = CGRectMake(0, 5, 320, line.image.size.height);
     line.tag=2932;
     [self.view addSubview:line];
     [self.view bringSubviewToFront:line];
     [line release];*/
    
    for (UIButton *btn in self.monthList)
    {
        [self.dateScroller addSubview:btn];
        // [self.dateScroller bringSubviewToFront:btn];
    }
    
    [self scrollToCurrentMonth];
    
    //[self _logScrollPosition:self.dateScroller];
}


-(void)initializeDateStrip
{
    // +/- 12 months to the curDate
    
    self.monthList = [[NSMutableArray alloc] init];
    self.dateList = [[NSMutableArray alloc] init];
    
    int year = [self.curDate year]-1;
    int month = [self.curDate month];
    
    for (int i=0; i<25;i++)
    {
        NSDate *_curDate = [Shared getNSDate:year :month :1];
        //MyDate *mydate = [[MyDate alloc] initWithDay:1 andWithMonth:month andWithYear:year];
        [self.dateList addObject:_curDate];
        
        float xLoc = i==0?0:(i*75);
        
        //UIButton *btn = [[UIButton alloc] initWithFrame:CGRectMake(xLoc, -10,75, 60)];
        UIButton *btn = [UIButton buttonWithType:UIButtonTypeCustom];
        btn.frame = CGRectMake(xLoc, -10,75, 50);
        
        btn.contentVerticalAlignment = UIControlContentVerticalAlignmentBottom;
        //btn.titleLabel.backgroundColor = [UIColor clearColor];
        
        if (12==i)
        {
            _lastBtnPicked = btn;
            //[btn setBackgroundColor:_pickedMonthColor];
            //[btn setBackgroundImage:[UIColor col] forState:<#(UIControlState)#>];
            //[btn setBackgroundImage:[UI] forState:<#(UIControlState)#>];
            btn.titleLabel.font =[UIFont fontWithName:@"Helvetica-Bold" size:FONTSIZE_PICKED];// [UIFont boldSystemFontOfSize:20.0f];
            [btn setTitleColor:PICKED_TEXT_COLOR forState:UIControlStateNormal];
            btn.layer.borderWidth = 0.50f;
            btn.layer.borderColor = [[UIColor darkGrayColor] CGColor];

        }
        else
        {
            [btn setBackgroundColor:self._notPickedMonthColor];//[UIColor blackColor]];
            btn.titleLabel.font =[UIFont fontWithName:@"Helvetica-Bold" size:FONTSIZE_UNPICKED];// [UIFont boldSystemFontOfSize:18.0f];
            [btn setTitleColor:TEXT_COLOR forState:UIControlStateNormal];
            btn.layer.borderWidth = 0.25f;
            btn.layer.borderColor = [_pickedMonthBorderColor CGColor];

        }
        
        /*btn.layer.masksToBounds = NO;
        //btn.layer.borderWidth = 1.0f;
        
        btn.layer.shadowColor = [UIColor whiteColor].CGColor;
        btn.layer.shadowOpacity = 0.25;
        btn.layer.shadowRadius = 8;
        btn.layer.shadowOffset = CGSizeMake(1.0f, 1.0f);*/
        
        btn.layer.cornerRadius = ROUND_CORNER;
        
                
        //[btn setBackgroundImage:[UIImage imageNamed:@"monthBtn.png"] forState:UIControlStateNormal];
        
       // [btn setBackgroundImage:[UIImage imageNamed:@"btnPressed.png"] forState:UIControlStateHighlighted];
        [btn addTarget:self
                action:@selector(pickADate:)
      forControlEvents:UIControlEventTouchUpInside];
        
        //btn.titleLabel.font = [UIFont boldSystemFontOfSize:14.0f];
        
        
        
        //btn.imageView.layer.cornerRadius = 10.0f;
        //btn.titleLabel.layer.cornerRadius = 10.0f;
        btn.titleLabel.numberOfLines = 2;
        btn.titleLabel.textAlignment = UITextAlignmentCenter;
        
        btn.tag = (i+1) * 100;
        
        NSString* monthString = [self._monthNames objectAtIndex:(month-1)];
        NSString *yearString = [NSString stringWithFormat:@"\n%d", year];
        
        NSString *btnStr = [monthString stringByAppendingString:yearString] ;
        NSLog(@"*** Date Btn Tite = %@", btnStr);

        [btn setTitle:btnStr forState:UIControlStateNormal];
        [self.monthList addObject:btn];
        [btn release];
        
        //int curMonth = month;
        //int curYear = year;
        year = month==12?year+1:year;
        month = month==12?1:month + 1;
        
        _iCurrentSelectedMonth = 13;
        
    }
}

-(void)navigateMonth:(int)dir
{
    int nextSelection = _iCurrentSelectedMonth/100;
    
    nextSelection = dir==1? nextSelection+1:nextSelection-1;
    
    if (nextSelection<1 || nextSelection>25) return;
    
    UIButton *btn = [self.monthList objectAtIndex:nextSelection-1];
    //_lastBtnPicked = btn;
    
    [self pickADate :btn];
    
    float newX = dir==1?self.dateScroller.contentOffset.x + 75:self.dateScroller.contentOffset.x - 75;
    [self.dateScroller scrollRectToVisible:CGRectMake(0, 0, 320, 40) animated:NO];
    [self.dateScroller scrollRectToVisible:CGRectMake(newX, 0, 320, 40) animated:NO];
}

-(void)navigateToDate:(NSDate *)inDate
{
    //check if in range:
    BOOL bFound = NO;
    int newDateIndex = 0;
    for (NSDate *oneDateInList in self.dateList)
    {
        if ([inDate year] == [oneDateInList year] && [inDate month] == [oneDateInList month])
        {
            bFound = YES;
            break;
        }
        newDateIndex++;
    }
    if (!bFound) return;
    UIButton *btn = [self.monthList objectAtIndex:newDateIndex];
    [self pickADate:btn];
    [self.dateScroller scrollRectToVisible:CGRectMake(0, 0, 320, 40) animated:NO];
    [self.dateScroller scrollRectToVisible:CGRectMake(btn.frame.origin.x, 0, 320, 40) animated:NO];
    
}

-(void)_logScrollPosition:(id)sender
{
    //UIScrollView *scrollView = sender;
    //NSLog(@"x=%f y=%f", scrollView.contentOffset.x, scrollView.contentOffset.y);
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView
{
    //[self _logScrollPosition:scrollView];
}

-(void)pickADate:(id)sender
{
    UIButton *btn = sender;
    if (_lastBtnPicked!=nil)
    {
        _lastBtnPicked.backgroundColor = self._notPickedMonthColor;//[UIColor blackColor];
        _lastBtnPicked.titleLabel.font = [UIFont boldSystemFontOfSize:FONTSIZE_UNPICKED];
        [_lastBtnPicked setTitleColor:TEXT_COLOR forState:UIControlStateNormal];
        
        _lastBtnPicked.layer.borderWidth = 0.25f;
        
        _lastBtnPicked.layer.borderColor = _pickedMonthBorderColor.CGColor;//[[UIColor darkGrayColor] CGColor];

    }
    
    btn.layer.cornerRadius = ROUND_CORNER;
    
    [btn setBackgroundColor:_pickedMonthColor];
    //btn.titleLabel.backgroundColor = [UIColor clearColor];
    btn.layer.cornerRadius = ROUND_CORNER;
    
    NSDate *date = [self.dateList objectAtIndex:(btn.tag/100)-1];
    //self.curDate = date;
    btn.titleLabel.font = [UIFont boldSystemFontOfSize:FONTSIZE_PICKED];
    [btn setTitleColor:PICKED_TEXT_COLOR forState:UIControlStateNormal];
    
    btn.layer.borderWidth = 0.5f;
    btn.layer.borderColor = [_pickedMonthBorderColor CGColor];
    
    /*UIImageView *lView = [self getLineView];
    

    [self.view bringSubviewToFront:lView];
    [btn sendSubviewToBack:lView];*/
    
    
    [self.delegate pickADateFromStrip:date];
    _lastBtnPicked = btn;
    _iCurrentSelectedMonth = btn.tag;
    /*
    [self.dateScroller scrollRectToVisible:CGRectMake(0, 0, 320, 50) animated:NO];
    [self.dateScroller scrollRectToVisible:CGRectMake(((self.dateScroller.contentSize.width/25) * btn.tag)-225, 0, 320, 50) animated:NO];
    */
}



/*-(void)dateNavjgateValue:(NSDate *)inDate
{
    NSDate *_today = curDate;//[NSDate date];
    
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
}*/

- (void)didReceiveMemoryWarning
{
    // Releases the view if it doesn't have a superview.
    [super didReceiveMemoryWarning];
    
    // Release any cached data, images, etc that aren't in use.
}

-(id)getLineView
{
    UIImageView *lView = (UIImageView *)[self.view viewWithTag:2932];
    return lView;
}
#pragma mark - View lifecycle


-(void)scrollToCurrentMonth
{
    [self scrollToCurrentMonth:NO];
}

-(void)scrollToCurrentMonth:(BOOL)animate
{
    if (_lastBtnPicked!=nil)
    {
        _lastBtnPicked.backgroundColor = self._notPickedMonthColor;//[UIColor blackColor];
        _lastBtnPicked.titleLabel.font =[UIFont fontWithName:@"Helvetica-Bold" size:FONTSIZE_PICKED];//[UIFont boldSystemFontOfSize:20.0f];
        [_lastBtnPicked setTitleColor:TEXT_COLOR forState:UIControlStateNormal];
        
        _lastBtnPicked.layer.borderWidth = 0.25f;
        _lastBtnPicked.layer.borderColor = _pickedMonthBorderColor.CGColor;//[[UIColor darkGrayColor] CGColor];

    }
    
    UIButton *btn = [self.monthList objectAtIndex:12];
    
    [btn setBackgroundColor:_pickedMonthColor];
    [btn setTitleColor:PICKED_TEXT_COLOR forState:UIControlStateNormal];
    
    btn.layer.borderWidth = 0.5f;
    btn.layer.borderColor = [_pickedMonthBorderColor CGColor];
    btn.layer.cornerRadius = ROUND_CORNER;
    
    _lastBtnPicked.titleLabel.font =[UIFont fontWithName:@"Helvetica-Bold" size:FONTSIZE_UNPICKED];//[UIFont boldSystemFontOfSize:20.0f];
    
    [self.dateScroller scrollRectToVisible:CGRectMake(0, 0, 320, 40) animated:NO];
    [self.dateScroller scrollRectToVisible:CGRectMake((self.dateScroller.contentSize.width/2) - 160, 0, 320, 40) animated:NO];
    _lastBtnPicked = btn;
    _iCurrentSelectedMonth = btn.tag;
    
    [self pickADate:btn];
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
