//
//  PrayerPeriodsViewController.m
//  Prayer Tasks
//
//  Created by Issam Qadan on 10/17/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import "PrayerPeriodsViewController.h"

@implementation PrayerPeriodsViewController
@synthesize  nightTimePeriod, activeSavedSettings, selectedPrayerTimes, whereToInsertTheIndicator, prayerPeriods, fxLocation, fWidth, prayerTimes, pf, prayerTimesHourByHour, FajrPeriod, ThuhrPeriod, AsrPeriod, MaghribPeriod, IshaPeriod, fScale, delegate, waitingToBeReady, pview, prayerDate, fyLocation, PrayerUpRecognizer, PrayerDownRecognizer;

-(void)dealloc
{
    [nightTimePeriod release]; 
    [activeSavedSettings release]; 
    [selectedPrayerTimes release]; 
    //[whereToInsertTheIndicator release]; 
    [prayerPeriods release]; 
    [prayerTimes release]; 
    [pf release]; 
    [prayerTimesHourByHour release]; 
    [FajrPeriod release]; 
    [ThuhrPeriod release]; 
    [AsrPeriod release]; 
    [MaghribPeriod release]; 
    [IshaPeriod release]; 
    [waitingToBeReady release];
    [pview release]; 
    [prayerDate release]; 
    [PrayerUpRecognizer release]; 
    [PrayerDownRecognizer release];
    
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

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil withPrayerDate:(NSDate *)inPrayerDate
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) 
    {
        self.prayerDate =  inPrayerDate;
        self.prayerPeriods = [[NSMutableArray alloc]initWithCapacity:6];
        
        for (int i=0;i<6;i++)
        {
            UIButton *btn = [[UIButton alloc] init];
            btn.tag = [[NSString stringWithFormat:@"111%i", i] intValue];
            [self.view addSubview:btn];
            [self.prayerPeriods addObject:btn];
            [btn release];
        }
        // Do any additional setup after loading the view from its nib.
        
        self.pf = [[PrayerFactory alloc] initWithDate:self.prayerDate];
        self.pf.delegate = self;
        self.selectedPrayerTimes = [[NSMutableArray alloc]initWithCapacity:6];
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

#pragma mark - View lifecycle

- (void)viewDidLoad
{
    [super viewDidLoad];
    //self.view.backgroundColor = [UIColor whiteColor];
    
    /*if (self.PrayerUpRecognizer==nil)
	{
		UISwipeGestureRecognizer *nrecognizer = [[UISwipeGestureRecognizer alloc] initWithTarget:self action:@selector(moveToPreviousPrayer)];
		//UISwipeGestureRecognizerDirectionRight | UISwipeGestureRecognizerDirectionDown |  UISwipeGestureRecognizerDirectionUp
		[nrecognizer setDirection:(UISwipeGestureRecognizerDirectionUp)];
		[self.view addGestureRecognizer:nrecognizer];
		//self.flashCardRecognizer = recognizer;
		self.PrayerUpRecognizer = nrecognizer;
		[nrecognizer release];
	}
	
	if (self.PrayerDownRecognizer==nil)
	{
		UISwipeGestureRecognizer *precognizer = [[UISwipeGestureRecognizer alloc] initWithTarget:self action:@selector(moveToNextPrayer)];
		//UISwipeGestureRecognizerDirectionRight | UISwipeGestureRecognizerDirectionDown |  UISwipeGestureRecognizerDirectionUp
		[precognizer setDirection:(UISwipeGestureRecognizerDirectionDown)];
		[self.view addGestureRecognizer:precognizer];
		//self.flashCardRecognizer = precognizer;
		self.PrayerDownRecognizer = precognizer;
		[precognizer release];
	}*/

    
    //self.view.backgroundColor = [UIColor yellowColor];
    
    /*self.prayerPeriods = [[NSMutableArray alloc]initWithCapacity:5];
    
    for (int i=0;i<5;i++)
    {
        UIButton *btn = [[UIButton alloc] init];
        btn.tag = [[NSString stringWithFormat:@"111%i", i] intValue];
        [self.view addSubview:btn];
        [self.prayerPeriods addObject:btn];
        [btn release];
    }
    // Do any additional setup after loading the view from its nib.
    
    self.pf = [[PrayerFactory alloc] initWithDate:self.prayerDate];
    self.pf.delegate = self;
    self.selectedPrayerTimes = [[NSMutableArray alloc]initWithCapacity:6];*/
    
    //float yLoc = [PrayerPeriodsViewController getYLocation:[[MyTime alloc]initWithNSDate:self.prayerDate] :1];
    //PrayerPeriodsView *pview = (PrayerPeriodsView *)self.view;
    //self.pview._yLoaction = yLoc;
    //[self.pview drawPrayerLine:yLoc];
}

- (void)touchesEnded:(NSSet *)touches withEvent:(UIEvent *)event 
{
	//Get all the touches.
	NSSet *allTouches = [event allTouches];
	
	UITouch *touch = [[allTouches allObjects] objectAtIndex:0];
	
	//Number of touches on the screen
	switch ([allTouches count])
	{
		case 1:
			//Get the first touch.
			
			if ([touch tapCount]==1)
			{
				 [self.delegate gotoNextPrayer];
			}
			break;
		default:
			break;
	}
    
}


-(void)moveToPreviousPrayer
{
    [self.delegate gotoPreviousPrayer];
}

-(void)moveToNextPrayer
{
    [self.delegate gotoNextPrayer];
}

- (void)viewDidUnload
{
    [super viewDidUnload];
    // Release any retained subviews of the main view.
    // e.g. self.myOutlet = nil;
}

-(void)tapToHide
{
    [self.delegate tapToHide];
}

-(void)go
{
    if (self.activeSavedSettings !=nil)
    {
        //self.pf.
        [self.pf calculateWithSavedLocation:self.activeSavedSettings];
    }
    else
    {
        [self.pf refreshLocation];
    }
}

-(void)updateCalcWithDate:(NSDate *)inDate
{
    self.prayerDate = inDate;
    [self.pf calculateWithDate:self.prayerDate];
    
}

-(void)prayerIsUpdated:(PrayerFactory *)prayerFactory
{
    [self.selectedPrayerTimes removeAllObjects];
    
    self.prayerTimes = prayerFactory.prayer.times;
    
    [self.selectedPrayerTimes addObject:self.pf.prayer.calc.fajrTime];
    [self.selectedPrayerTimes addObject:self.pf.prayer.calc.shoruqTime];
    [self.selectedPrayerTimes addObject:self.pf.prayer.calc.thuhrTime];
    [self.selectedPrayerTimes addObject:self.pf.prayer.calc.asrTime];
    [self.selectedPrayerTimes addObject:self.pf.prayer.calc.maghribTime];
    [self.selectedPrayerTimes addObject:self.pf.prayer.calc.ishaTime];
    
    self.prayerTimesHourByHour = prayerFactory.prayer.timesDayView;  
    [self _createPrayerPeriods];
    [self.delegate prayerPeriodsIsUpdated:self];
}

-(void)prayerIsCalculated:(PrayerFactory *)prayerFactory
{
    [self.selectedPrayerTimes removeAllObjects];
    /*for (UIButton *btn in self.prayerPeriods)
    {
        for (UILabel *lbl in btn.subviews)
        {
            [lbl removeFromSuperview];
            NSLog(@"removed : %@", lbl.text);
        }
        [btn removeFromSuperview];
    }
     */
    
    NSLog(@">PrayerIsCalculated callback enetered");
    //self.pf = prayerFactory;
    self.prayerTimesHourByHour = prayerFactory.prayer.timesDayView;  
    self.pf = prayerFactory;
    self.prayerTimes = self.pf.prayer.times;
    
    [self.selectedPrayerTimes addObject:self.pf.prayer.calc.fajrTime];
    [self.selectedPrayerTimes addObject:self.pf.prayer.calc.shoruqTime];
    [self.selectedPrayerTimes addObject:self.pf.prayer.calc.thuhrTime];
    [self.selectedPrayerTimes addObject:self.pf.prayer.calc.asrTime];
    [self.selectedPrayerTimes addObject:self.pf.prayer.calc.maghribTime];
    [self.selectedPrayerTimes addObject:self.pf.prayer.calc.ishaTime];
    
    //[self insertPrayerPeriods];
    [self _createPrayerPeriods];
    /*for (UIButton *btn in self.prayerPeriods )
    {
        [self.view addSubview:btn];
    }
     */
    
    //PrayerPeriodsView *pv =(PrayerPeriodsView *) self.view;
    //[pv drawRect:CGRectMake(0, 0, 10, 1)];
    NSLog(@"<PrayerIsCalculated callback exiting");
    [self.delegate prayerPeriodsAreReady:self];
    NSLog(@"prayerPeriodsAreReady delegate is called");
}

+(float)getYLocation:(MyTime *)curPrayerTime :(float) scale
{
    return (curPrayerTime.hour * 60 * scale) + (curPrayerTime.minute * scale);
}

+(NSMutableArray *)getColors:(float)fAlpha
{
    float colorAlpha = fAlpha;
    NSMutableArray *btnColors = [[[NSMutableArray alloc] initWithObjects:
                                  [[UIColor alloc] initWithRed:1.00 green:0.50 blue:0.25 alpha:colorAlpha],
                                  [[UIColor alloc] initWithRed:0.85 green:0.85 blue:0.95 alpha:colorAlpha],
                                  [[UIColor alloc] initWithRed:1.00 green:0.00 blue:0.00 alpha:colorAlpha],
                                  [[UIColor alloc] initWithRed:0.15 green:0.75 blue:0.15 alpha:colorAlpha],
                                  [[UIColor alloc] initWithRed:0.75 green:0.40 blue:0.06 alpha:colorAlpha],
                                  [[UIColor alloc] initWithRed:0.35 green:0.00 blue:0.25 alpha:colorAlpha], 
                                  nil] autorelease];
    return btnColors;
}

+(NSArray *)getColorsLight:(float)fAlpha
{
    float colorAlpha = fAlpha;
    NSArray *btnColors = [[[NSMutableArray alloc] initWithObjects:
                                  [[UIColor alloc] initWithRed:1.00 green:0.95 blue:0.90 alpha:colorAlpha],
                                  [[UIColor alloc] initWithRed:0.85 green:0.85 blue:0.95 alpha:colorAlpha],
                                  [[UIColor alloc] initWithRed:1.00 green:0.95 blue:0.95 alpha:colorAlpha],
                                  [[UIColor alloc] initWithRed:0.90 green:0.95 blue:0.90 alpha:colorAlpha],
                                  [[UIColor alloc] initWithRed:0.95 green:0.92 blue:0.90 alpha:colorAlpha],
                                  [[UIColor alloc] initWithRed:0.95 green:0.90 blue:0.92 alpha:colorAlpha], 
                                  nil] autorelease];
    return btnColors;
}

+(NSArray *)getColorsDark:(float)fAlpha
{
    float colorAlpha = fAlpha;
    NSArray *btnColors = [[[NSMutableArray alloc] initWithObjects:
                           [[UIColor alloc] initWithRed:0.10 green:0.05 blue:0.02 alpha:colorAlpha],
                           [[UIColor alloc] initWithRed:0.05 green:0.05 blue:0.10 alpha:colorAlpha],
                           [[UIColor alloc] initWithRed:0.10 green:0.05 blue:0.05 alpha:colorAlpha],
                           [[UIColor alloc] initWithRed:0.05 green:0.10 blue:0.05 alpha:colorAlpha],
                           [[UIColor alloc] initWithRed:0.10 green:0.05 blue:0.03 alpha:colorAlpha],
                           [[UIColor alloc] initWithRed:0.10 green:0.03 blue:0.05 alpha:colorAlpha], 
                           nil] autorelease];
    return btnColors;
}

-(NSMutableArray *)_getColors:(float)fAlpha
{
    float colorAlpha = fAlpha;
    /*NSMutableArray *btnColors = [[[NSMutableArray alloc] initWithObjects:
                                 [[UIColor alloc] initWithRed:0.12 green:0.05 blue:0.35 alpha:colorAlpha],
                                 [[UIColor alloc] initWithRed:0.25 green:0.00 blue:0.00 alpha:colorAlpha],
                                 [[UIColor alloc] initWithRed:0.55 green:0.25 blue:0.12 alpha:colorAlpha],
                                 [[UIColor alloc] initWithRed:0.25 green:0.12 blue:0.06 alpha:colorAlpha],
                                 [[UIColor alloc] initWithRed:0.10 green:0.00 blue:0.25 alpha:colorAlpha], 
                                 nil] autorelease];*/
    
    NSMutableArray *btnColors = [[[NSMutableArray alloc] initWithObjects:
                                  [[UIColor alloc] initWithRed:1.00 green:0.50 blue:0.25 alpha:colorAlpha],
                                  [[UIColor alloc] initWithRed:0.85 green:0.85 blue:0.95 alpha:colorAlpha],
                                  [[UIColor alloc] initWithRed:1.00 green:0.00 blue:0.00 alpha:colorAlpha],
                                  [[UIColor alloc] initWithRed:0.15 green:0.75 blue:0.15 alpha:colorAlpha],
                                  [[UIColor alloc] initWithRed:0.75 green:0.40 blue:0.06 alpha:colorAlpha],
                                  [[UIColor alloc] initWithRed:0.35 green:0.00 blue:0.25 alpha:colorAlpha], 
                                  nil] autorelease];
    return btnColors;
}

-(UIButton *)getOnePeriod:(MyTime *)curTime :(MyTime *)nextTime :(NSString *)caption
{
    PrayerPeriodBlock *_blockRect = [[PrayerPeriodBlock alloc] initWithStartPrayer:curTime andWithEndTime:nextTime andWithIndex:0];
    _blockRect.fWidth = self.fWidth;
    _blockRect.fScale = self.fScale;
    _blockRect.fxLocation = self.fxLocation;
    _blockRect.fyLocation = self.fyLocation;
    
    [_blockRect setupBlock];
    
    int iTag = [[NSString stringWithFormat:@"111%i", 10] intValue];
    
    UIButton *btn = nil;
    btn = (UIButton *)[self.view viewWithTag:iTag];
    
    if (btn == nil)
    {
        btn = [[UIButton alloc] initWithFrame:_blockRect.blockRect];
        btn.tag = iTag;
    }
    else
    {
        btn.frame = _blockRect.blockRect;
    }
    
    btn.userInteractionEnabled = NO;
        
    UILabel *lbl = nil;
    
    [[btn viewWithTag:999] removeFromSuperview];
    
    if (lbl==nil)
    {
        lbl = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, _blockRect.height, _blockRect.fWidth)];
        lbl.tag=999;
    }
    else
    {
        lbl.frame = CGRectMake(0, 0, _blockRect.height, _blockRect.fWidth);
    }
    
    lbl.textColor = [UIColor darkGrayColor];
    lbl.text = [NSString stringWithFormat:@"%@", caption];
    lbl.backgroundColor = [UIColor clearColor];
    lbl.textAlignment = UITextAlignmentCenter;
    lbl.font = [UIFont fontWithName:@"TrebuchetMS-Bold" size:12.0f];
    
    lbl.transform  = CGAffineTransformMakeRotation( M_PI/2 );
    lbl.frame = CGRectMake(0, 0, _blockRect.fWidth, _blockRect.height);
    [btn addSubview:lbl];
    [lbl release];
    
    btn.titleLabel.font = [UIFont fontWithName:@"TrebuchetMS-Bold" size:9.0f];
    btn.layer.borderWidth = 0.75f;
    btn.layer.cornerRadius = 2.5f;
    //btn.layer.borderColor = [[_borderColors objectAtIndex:_index ] CGColor];
    //btn.layer.backgroundColor = [[UIColor whiteColor] CGColor];
    [btn setTitleColor: [UIColor whiteColor] forState:UIControlStateNormal];
    
    [btn addTarget:self
            action:@selector(saySomething:)
  forControlEvents:UIControlEventTouchUpInside];
    
    return btn;
}

-(void)refreshPeriodTitle
{
    
}

-(void) _createPrayerPeriods
{
    float colorAlpha = 0.25;
    NSMutableArray *btnColors = [self _getColors:colorAlpha];/*[[NSMutableArray alloc] initWithObjects:
                                 [[UIColor alloc] initWithRed:0.12 green:0.05 blue:0.35 alpha:colorAlpha],
                                 [[UIColor alloc] initWithRed:0.25 green:0.00 blue:0.00 alpha:colorAlpha],
                                 [[UIColor alloc] initWithRed:0.55 green:0.25 blue:0.12 alpha:colorAlpha],
                                 [[UIColor alloc] initWithRed:0.25 green:0.12 blue:0.06 alpha:colorAlpha],
                                 [[UIColor alloc] initWithRed:0.10 green:0.00 blue:0.25 alpha:colorAlpha], 
                                 nil];*/
    NSMutableArray *textColors = [self _getColors:1.0f];
    NSMutableArray *_borderColors = [self _getColors:0.25];
    
    int _index=0;
    
    int hoursUntil12AM =0;
    int minutesUntilHour=0;
    
    int hoursAfter12AM = 0;
    int minutesAfterHour = 0;
    
    MyTime *ishaEndPeriod = nil;
    
    //MyTime *midnight = [[MyTime alloc] initWithHour:0 andWithMinutes:0 andWithSeconds:0];
    
    MyTime *curTime = [[MyTime alloc] initWithHour:0 andWithMinutes:0 andWithSeconds:0];
    MyTime *nextTime = [self.selectedPrayerTimes objectAtIndex:0];
    
    UIButton *btn = [self getOnePeriod:curTime :nextTime :@"Night الليل"];
    btn.layer.borderColor = [[UIColor grayColor] CGColor];
    //btn.layer.backgroundColor = [[UIColor whiteColor] CGColor];
    [btn setBackgroundColor:[[UIColor alloc] initWithRed:0.70 green:0.70 blue:0.80 alpha:0.55f]];
    btn.layer.borderColor = [btn.backgroundColor CGColor];
    [self.view addSubview:btn];
    
    [self.prayerPeriods addObject:btn];
    [btn release];
    
    for (MyTime *curTime in self.selectedPrayerTimes)
    {
        int curIndex = [self.selectedPrayerTimes indexOfObject:curTime];
        //if (1==curIndex) continue;
        
        MyTime *nextTime = nil;
        
        if (curIndex == [self.selectedPrayerTimes count]-1)
        {
            hoursUntil12AM = 23-curTime.hour;
            minutesUntilHour = 60-curTime.minute;
            
            //int hoursDiff =(int) (0.5 * (((hoursUntil12AM * 60) + (hoursAfter12AM * 60)))/60);
            //int minsDiff = (int) (0.5 * (minutesAfterHour + minutesUntilHour));
            
            //NSDate *nextNSDate = curTime.curDate;
            
            
            //NSDate *newTime = [nextNSDate addTimeInterval:(hoursDiff * 60 * 60) + minsDiff * 60];
            
            nextTime = [MyTime addHour:curTime:hoursUntil12AM andAddMinutes:minutesUntilHour];
            //nextTime = [[MyTime alloc] initWithNSDate:nextNSDate];
        }
        else
        {
            if (0==_index) // fajr
            {
                hoursAfter12AM = curTime.hour;
                minutesAfterHour = curTime.minute;
            }
            
            nextTime = [self.selectedPrayerTimes objectAtIndex:curIndex+1];
        }
        
        PrayerPeriodBlock *_blockRect = [[PrayerPeriodBlock alloc] initWithStartPrayer:curTime andWithEndTime:nextTime andWithIndex:curIndex];
        _blockRect.fWidth = self.fWidth;
        _blockRect.fScale = self.fScale;
        _blockRect.fxLocation = self.fxLocation;
        _blockRect.fyLocation = self.fyLocation;
        
        [_blockRect setupBlock];
        
        //UIButton *btn = [[UIButton alloc] initWithFrame:_blockRect.blockRect];
        //UIButton *btn = [[UIButton alloc] initWithFrame:_blockRect.blockRect];
        
        int iTag = [[NSString stringWithFormat:@"111%i", _index] intValue];
        
        UIButton *btn = nil;
        btn = (UIButton *)[self.view viewWithTag:iTag];
        
        if (btn == nil)
        {
            btn = [[UIButton alloc] initWithFrame:_blockRect.blockRect];
            btn.tag = iTag;
        }
        else
        {
            btn.frame = _blockRect.blockRect;
        }
        
        btn.userInteractionEnabled = NO;
        
        //NSString *text = _blockRect.name;
        //[text drawAtPoint:CGPointMake(0.0f, 30.0f) withFont:[UIFont fontWithName:@"Courier" size:12.0f]];
        
        //UILabel *titleLbl = [[UILabel alloc]initWithFrame:CGRectMake(0, 0, 20, 80)];
        
        //UILabel *lbl = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, _blockRect.height, _blockRect.fWidth)];
        
        UILabel *lbl = nil;
        
        //lbl = (UILabel *)[btn viewWithTag:999];
        [[btn viewWithTag:999] removeFromSuperview];
        
        if (lbl==nil)
        {
            lbl = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, _blockRect.height, _blockRect.fWidth)];
            lbl.tag=999;
        }
        else
        {
            lbl.frame = CGRectMake(0, 0, _blockRect.height, _blockRect.fWidth);
        }
        
        
        lbl.text = [NSString stringWithFormat:@"%@ %@", _blockRect.name, _blockRect.nameA];
        /*if (curIndex == [self.selectedPrayerTimes count]-1)
        {
            lbl.text = [NSString stringWithFormat:@"%@ until %@", lbl.text, [ishaEndPeriod toString]];
        }*/
        lbl.backgroundColor = [UIColor clearColor];
        if (curIndex==1)
        {
            lbl.textColor = [UIColor darkGrayColor
                             ];//[textColors objectAtIndex:_index];
            
        }
        else
        {
            lbl.textColor = [textColors objectAtIndex:_index];
            
        }
        
        lbl.textAlignment = UITextAlignmentCenter;
        lbl.font = [UIFont fontWithName:@"TrebuchetMS-Bold" size:12.0f];
        
        lbl.transform  = CGAffineTransformMakeRotation( M_PI/2 );
        lbl.frame = CGRectMake(0, 0, _blockRect.fWidth, _blockRect.height);
        [btn addSubview:lbl];
        //[btn sendSubviewToBack:lbl];
        [lbl release];
        
        /*titleLbl.font = [UIFont fontWithName:@"TrebuchetMS-Bold" size:12.0f];
        titleLbl.textColor = [UIColor whiteColor];
        titleLbl.backgroundColor = [UIColor clearColor];
        titleLbl.text = _blockRect.name;*/
        
        //[btn addSubview:titleLbl];
        btn.titleLabel.font = [UIFont fontWithName:@"TrebuchetMS-Bold" size:9.0f];
        //[btn setTitle:_blockRect.name forState:UIControlStateNormal];
        //btn.titleLabel.transform = CGAffineTransformMakeRotation( M_PI/2 );
        //btn.titleLabel.frame = CGRectMake(0, 0, 100, 100);
        
        btn.layer.borderColor = [[_borderColors objectAtIndex:_index ] CGColor];
        //btn.layer.backgroundColor = [[UIColor whiteColor] CGColor];
        [btn setBackgroundColor:[btnColors objectAtIndex:_index]];//[[UIColor alloc] initWithRed:0.30 green:0.15 blue:0.05 alpha:0.10]];//[btnColors objectAtIndex:_index]];
        [btn setTitleColor: [UIColor whiteColor] forState:UIControlStateNormal];
        
        btn.layer.borderWidth = 0.75f;
        btn.layer.cornerRadius = 2.5f;
        
        //[btn setBackgroundColor:[UIColor whiteColor]];
         _index++;
        
        [btn addTarget:self
				action:@selector(saySomething:)
	  forControlEvents:UIControlEventTouchUpInside];
        
        //[self.prayerPeriods addObject:btn];
        [self.prayerPeriods addObject:btn];
        [btn release];
    }
    
    self.FajrPeriod = [self.prayerPeriods objectAtIndex:0];
    self.ThuhrPeriod = [self.prayerPeriods objectAtIndex:1];
    self.AsrPeriod = [self.prayerPeriods objectAtIndex:2];
    self.MaghribPeriod = [self.prayerPeriods objectAtIndex:3];
    self.IshaPeriod = [self.prayerPeriods objectAtIndex:4];
}

-(void) insertPrayerPeriods
{
    /*NSMutableArray *btnColors = [[NSMutableArray alloc] initWithObjects:
                                 [[UIColor alloc] initWithRed:0.55 green:0.25 blue:0.00 alpha:1.0],
                                 [[UIColor alloc] initWithRed:0.25 green:0.25 blue:0.50 alpha:1.0],
                                 [[UIColor alloc] initWithRed:0.25 green:0.50 blue:0.50 alpha:1.0],
                                 [[UIColor alloc] initWithRed:0.50 green:0.25 blue:0.25 alpha:1.0],
                                 [[UIColor alloc] initWithRed:0.00 green:0.00 blue:0.25 alpha:1.0], nil];*/
    
    //for (int i=0; i<[self.prayerTimes count]; i++)
    
    int iColorIndex=0;
    
    for (MyTime *curPrayerTime in self.selectedPrayerTimes )
    {
        int curIndex =[self.selectedPrayerTimes indexOfObject:curPrayerTime];
        //MyTime *curPrayerTime = [self.selectedPrayerTimes objectAtIndex:curIndex];
        
        if (1 == curIndex) continue;
        
        NSLog(@"curIndex = %i prayerName=%@ %@", curIndex, curPrayerTime.enPrayerLabel, [curPrayerTime toString]);
        
        //NSLog(@"curIndex=%i", curIndex);
        
        float fajrLocation;
        
        float curPrayerStartLocation = [PrayerPeriodsViewController getYLocation:curPrayerTime :self.fScale];
        //(curPrayerTime.hour * 60 * self.fScale) + (curPrayerTime.minute * self.fScale);
        
        if (0 == curIndex)
        {
            fajrLocation = curPrayerStartLocation;
        }
    
        float curPrayerHeight;
        if (curIndex <[self.selectedPrayerTimes count]-1)
        {
            MyTime *nextPrayer = [self.selectedPrayerTimes objectAtIndex:curIndex+1];
            
            float nextPrayerLocation = [PrayerPeriodsViewController getYLocation:nextPrayer :self.fScale];
            //(nextPrayer.hour * 60 * self.fScale) + (nextPrayer.minute * self.fScale);
            curPrayerHeight = nextPrayerLocation - curPrayerStartLocation;
        }
        else
        {
            //MyTime *MagribTIme = [self.selectedPrayerTimes objectAtIndex:4];
            
            curPrayerHeight = 60;
        }
        
        CGRect loc = CGRectMake(self.fxLocation, curPrayerStartLocation, self.fWidth, curPrayerHeight);
        UIButton *btn = [[UIButton alloc] initWithFrame:loc];
        btn.layer.borderWidth = 0.5f;
        //btn.layer.cornerRadius = 5.0f;
        //btn.layer.borderColor = [[UIColor blackColor]CGColor];
        
        
        [btn setBackgroundColor:[UIColor whiteColor]];//[btnColors objectAtIndex:iColorIndex]];
        
        
        [btn addTarget:self
				action:@selector(saySomething:)
	  forControlEvents:UIControlEventTouchUpInside];
        
        //[self.prayerPeriods addObject:btn];
        [self.prayerPeriods insertObject:btn atIndex:iColorIndex];
        [btn release];
        iColorIndex++;
    }
    
    self.FajrPeriod = [self.prayerPeriods objectAtIndex:0];
    self.ThuhrPeriod = [self.prayerPeriods objectAtIndex:1];
    self.AsrPeriod = [self.prayerPeriods objectAtIndex:2];
    self.MaghribPeriod = [self.prayerPeriods objectAtIndex:3];
    self.IshaPeriod = [self.prayerPeriods objectAtIndex:4];
    
    /*[self.FajrPeriod setBackgroundColor:[[UIColor alloc] initWithRed:0.55 green:0.250 blue:0.0 alpha:1.0]];
    [self.ThuhrPeriod setBackgroundColor:[[UIColor alloc] initWithRed:0.25 green:0.50 blue:0.50 alpha:1.0]];
    [self.AsrPeriod setBackgroundColor:[[UIColor alloc] initWithRed:0.50 green:0.25 blue:0.55 alpha:1.0]];
    [self.MaghribPeriod setBackgroundColor:[[UIColor alloc] initWithRed:0.25 green:0.45 blue:0.75 alpha:1.0]];
    [self.IshaPeriod setBackgroundColor:[[UIColor alloc] initWithRed:0.25 green:0.25 blue:0.55 alpha:1.0]];*/
    
    
}

-(void)toggleColor
{
    
}

-(void)saySomething:(id)sender
{
    UIButton *btn = sender;
   // [btn setTitle:@"Hi" forState:UIControlStateNormal];
    
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation
{
    // Return YES for supported orientations
    return (interfaceOrientation == UIInterfaceOrientationPortrait);
}

@end
