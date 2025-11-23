//
//  TodayGotoViewMenuController.m
//  Guided Cal
//
//  Created by Issam Qadan on 7/8/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import "TodayGotoViewMenuController.h"

@interface TodayGotoViewMenuController ()

@end

@implementation TodayGotoViewMenuController

@synthesize btnToday, delegate, bgiv;

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) {
        // Custom initialization
    }
    return self;
}

- (void)viewDidLoad
{
    [super viewDidLoad];

    [self updateBG];
    
    UIView *colorView = [[UIView alloc] initWithFrame:self.view.frame];
    colorView.userInteractionEnabled = NO;
    colorView.layer.cornerRadius = self.view.layer.cornerRadius;
    //colorView.backgroundColor = [[UIColor alloc] initWithRed:0.8 green:0.5 blue:0.2 alpha:0.35];
    //colorView.backgroundColor = [[UIColor alloc] initWithRed:0.9 green:0.65 blue:0.4 alpha:0.35];
    //colorView.backgroundColor = [[UIColor alloc] initWithRed:0.9 green:0.75 blue:0.5 alpha:0.35];
    colorView.backgroundColor =  [[UIColor alloc] initWithRed:0.8 green:0.5 blue:0.2 alpha:0.10];;
    //colorView.backgroundColor = [[UIColor alloc] initWithRed:1.0f green:0.90f blue:0.80f alpha:0.30f];//[[UIColor alloc] initWithRed:0.3 green:0.15 blue:0.0 alpha:0.35];
    
    //colorView.backgroundColor = [[UIColor alloc] initWithRed:1.0f green:0.75f blue:0.50f alpha:0.30f];//[[UIColor alloc] 
    
    [self.view addSubview:colorView];
    // Do any additional setup after loading the view from its nib.
}

-(void)updateBG
{
    int menuMode = [Shared getSettings]._showTodayOrGoto;
    if (menuMode==0 || menuMode==1)
    {
        menuMode=2;
    }
    else 
    {
        menuMode=1;
    }
    NSString *bg = menuMode==0?@"todayGotoMenu_1.png":[NSString stringWithFormat:@"todayGotoMenu_%i.png", menuMode];
    btnToday.tag = menuMode;
    //self.bgiv.image = 
    self.view.backgroundColor = [UIColor colorWithPatternImage:[UIImage imageNamed:bg]];
    
}

-(IBAction)tabMode:(id)sender
{
    UIButton *btn = sender;
    
    [self.delegate selectedMode:self :btn.tag];
}

- (void)viewDidUnload
{
    [super viewDidUnload];
    // Release any retained subviews of the main view.
    // e.g. self.myOutlet = nil;
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation
{
    return (interfaceOrientation == UIInterfaceOrientationPortrait);
}

@end
