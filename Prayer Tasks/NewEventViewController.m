//
//  NewEventViewController.m
//  Guided Cal
//
//  Created by Issam Qadan on 2/20/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import "NewEventViewController.h"

@implementation NewEventViewController

@synthesize btnCreateEvent, btnCreatePrayerRelatedEvent, delegate;

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) 
    {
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
    self.view.backgroundColor = [UIColor colorWithPatternImage:[UIImage imageNamed:@"addMenu.png"]];//@"NewEventMenu.png"
    
    self.btnCreatePrayerRelatedEvent.backgroundColor = [UIColor colorWithWhite:0.95f alpha:1.0f];//[[UIColor alloc] initWithRed:0.0 green:0.5 blue:0.0 alpha:1.0f];
    self.btnCreatePrayerRelatedEvent.layer.cornerRadius = 5.0f;
    self.btnCreatePrayerRelatedEvent.layer.borderColor = [UIColor colorWithWhite:0.55 alpha:1.0f].CGColor;
    self.btnCreatePrayerRelatedEvent.layer.borderWidth = 0.75f;
    
    self.btnCreateEvent.backgroundColor = [UIColor colorWithWhite:0.95f alpha:1.0f];//[[UIColor alloc] initWithRed:0.0 green:0.0 blue:0.5 alpha:1.0f];//
    self.btnCreateEvent.layer.cornerRadius = 5.0f;
    self.btnCreateEvent.layer.borderColor = [UIColor colorWithWhite:0.55 alpha:1.0f].CGColor;
    self.btnCreateEvent.layer.borderWidth = 0.75f;
    
    //[Shared addGradient:self.btnCreateEvent];
    //[Shared addGradient:self.btnCreatePrayerRelatedEvent];

    [self.btnCreateEvent setTitleColor:[UIColor blueColor] forState:UIControlStateHighlighted];
    [self.btnCreatePrayerRelatedEvent setTitleColor:[UIColor blueColor] forState:UIControlStateHighlighted];
    
    // Do any additional setup after loading the view from its nib.
}

- (void)viewDidUnload
{
    [super viewDidUnload];
    // Release any retained subviews of the main view.
    // e.g. self.myOutlet = nil;
}

-(IBAction)createEvent:(id)sender
{
    //[self.view removeFromSuperview];
    [self.delegate newEventCreated:self]; 
}
-(IBAction)createPrayerEvent:(id)sender
{
   // [self.view removeFromSuperview];
    [self.delegate newEventPrayerCreated:self];
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation
{
    // Return YES for supported orientations
    return (interfaceOrientation == UIInterfaceOrientationPortrait);
}

@end
