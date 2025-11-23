//
//  CustomeAnglesViewController.m
//  Guided Cal
//
//  Created by Issam Qadan on 5/21/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import "CustomeAnglesViewController.h"

#define NICE_BLUE_LIGHT [[UIColor alloc] initWithRed:0.6 green:0.6 blue:0.65 alpha:1]
#define NICE_BLUE [[UIColor alloc] initWithRed:0.4 green:0.4 blue:0.45 alpha:1]
#define NICE_BLUE_DARK [[UIColor alloc] initWithRed:0.25 green:0.25 blue:0.30 alpha:1]
#define NICE_BLUE_DARKEST [[UIColor alloc] initWithRed:0.05 green:0.05 blue:0.1 alpha:1]

@interface CustomeAnglesViewController ()

@end

@implementation CustomeAnglesViewController

@synthesize delegate, m_lblCurrentMethodName, m_container, m_lblFajrCaption,m_lblIshaCaption, m_lblLocation, m_lblFajr, m_lblIsha, m_stprFajr, m_stprIsha, m_btnSave;

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) 
    {
        // Custom initialization
    }
    return self;
}

- (void)viewDidLoad
{
    [super viewDidLoad];

    PrayerFactory *pf = [Shared getActivePrayerFactory];
    CalculationMethod *method = [[CalculationMethod getCalculationMethods] objectAtIndex:6];
    
    self.m_stprFajr.value = method.fajrAngle;
    self.m_stprIsha.value = method.ishaAngle;
    
    //self.m_stprFajr.alpha = 0.25f;
    //self.m_stprIsha.alpha = 0.25f;
    
    /*for (id imgv in self.m_stprFajr.subviews)
    {
        if ([imgv isKindOfClass:[UIButton class]])
        {
            UIButton *imgview = imgv;
            imgview = [UIButton buttonWithType:UIButtonTypeCustom];
            imgview.backgroundColor = [UIColor darkGrayColor];
            break;
            
        }
        
    }*/
    
    self.view.backgroundColor = [Shared getBGDarkColor];//NICE_BLUE_DARK;
    //UIView *containor = self.m_stprFajr.superview;
    m_container.backgroundColor = [[Shared getBGDarkColor] colorWithAlphaComponent:0.50];//[[UIColor alloc] initWithRed:0.8 green:0.8 blue:0.9 alpha:1];
    /*containor.layer.cornerRadius = 5.0f;
    containor.layer.borderColor = [UIColor darkGrayColor].CGColor;
    containor.layer.borderWidth = 1.0f;*/
    //[Shared addGradient:containor];
    m_container.backgroundColor = [UIColor colorWithPatternImage:[UIImage imageNamed:@"stepperBG.png"]];
    // Do any additional setup after loading the view from its nib.
    [self.m_btnSave setTitleColor:[Shared getTXTColor] forState:UIControlStateNormal];
    [self.m_btnSave setTitleColor:[Shared getBorderColor] forState:UIControlStateDisabled];
    [self.m_btnSave setTitleColor:[UIColor whiteColor] forState:UIControlStateHighlighted];
    
    self.m_btnSave.backgroundColor = [Shared getBGDarkColor];//[[UIColor alloc] initWithRed:0.0 green:0.5 blue:0.0 alpha:1];
    [Shared addGradient:self.m_btnSave];
    
    //self.m_lblFajr.text = [NSString stringWithFormat:@"%0.1f °", self.m_stprFajr.value];
    //self.m_lblIsha.text = [NSString stringWithFormat:@"%0.1f °", self.m_stprIsha.value];
    
    self.m_lblLocation.text = [[Shared getLocationInfoArray] objectAtIndex:0];
    self.m_lblIsha.textColor = [Shared getBGLightColor];
    self.m_lblFajr.textColor = [Shared getBGLightColor];
    self.m_lblLocation.textColor = [Shared getTXTColor];
    self.m_lblFajrCaption.textColor = NICE_BLUE;
    self.m_lblIshaCaption.textColor = NICE_BLUE;
    
    self.m_lblCurrentMethodName.textColor = NICE_BLUE_LIGHT;
    [self stepAngle:nil];
    //self.m_lblCurrentMethodName.text = [CalculationMethod isEquals:method.fajrAngle:method.ishaAngle];
}

- (void)viewDidUnload
{
    [super viewDidUnload];
    // Release any retained subviews of the main view.
    // e.g. self.myOutlet = nil;
}

-(void)viewDidDisappear:(BOOL)animated
{
    [super viewDidDisappear:animated];
    
    [self.delegate updateCustomValues:self];
}

-(IBAction)stepFajrAngle:(id)sender
{
    [self stepAngle:sender];
    
}
-(IBAction)stepIshaAngle:(id)sender
{
    [self stepAngle:sender];
}

-(IBAction)save:(id)sender
{
    SavedSettings *_settings = [Shared getSettings];
    _settings._customIshaAngle = self.m_stprIsha.value;
    _settings._customFajrAngle = self.m_stprFajr.value;
    
    [_settings saveSettings];
    
    self.m_lblCurrentMethodName.text = [CalculationMethod isEquals:self.m_stprFajr.value:self.m_stprIsha.value];
    
    [self.m_btnSave setEnabled:[self.m_lblCurrentMethodName.text length]==0];
    
}


-(void)stepAngle:(id)sender
{
    //if (sender==m_stprFajr)
    //{
        self.m_lblFajr.text = [NSString stringWithFormat:@"%0.1f °", self.m_stprFajr.value];
    //}
    
    //if (sender==m_stprIsha)
    //{
        self.m_lblIsha.text = [NSString stringWithFormat:@"%0.1f °", self.m_stprIsha.value];
    //}
    
    self.m_lblCurrentMethodName.text = [CalculationMethod isEquals:self.m_stprFajr.value:self.m_stprIsha.value];
    
    [self.m_btnSave setEnabled:[self.m_lblCurrentMethodName.text length]==0];
    
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation
{
    return (interfaceOrientation == UIInterfaceOrientationPortrait);
}

@end
