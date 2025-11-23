//
//  WaitingVIewController.m
//  Prayer Tasks
//
//  Created by Issam Qadan on 10/30/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import "WaitingVIewController.h"

@implementation WaitingViewController

@synthesize waitingIndicator= _waiting;
@synthesize waitingLabel = _waitingLabel;
@synthesize containor = _containor;
@synthesize delegate = __delegate;

-(void)dealloc
{
    [_containor release];
    [_waiting release];
    [_waitingLabel release];
    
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

-(id)init
{
    self = [super init];
    if (self) 
    {
        _waiting = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:UIActivityIndicatorViewStyleWhite];
        _waiting.tag = 911;
        _waiting.frame = CGRectMake(10, 33, 37, 37);
        
        _waitingLabel = [[UILabel alloc] initWithFrame:CGRectMake(50, 3, 210, 90)];
        _waitingLabel.tag = 912;
        _waitingLabel.text = @"Obtaining current location, please wait ...";
        _waitingLabel.font = [UIFont italicSystemFontOfSize:18.0f];
        _waitingLabel.backgroundColor = [UIColor clearColor];
        _waitingLabel.textColor = [UIColor lightGrayColor];
        _waitingLabel.numberOfLines = 10;
        _waitingLabel.textAlignment = UITextAlignmentCenter;
        
        self.view.frame = CGRectMake(0, 0, 260, 100);
        self.view.layer.cornerRadius = 5.0f;
        //self.view.backgroundColor = [UIColor blackColor];
        self.view.backgroundColor  = [[UIColor alloc] initWithRed:0.1 green:0.1 blue:0.1 alpha:0.75f];
        [self.view addSubview:_waiting];
        [self.view addSubview:_waitingLabel];        
    }
    return self;
}

-(void)updateWithCaption:(NSString *)caption
{
    _waitingLabel.text = caption;
}

-(id)initWithContainor:(id)inContainor
{
    [self init];
    [self insertView:inContainor];
    return self;
}

-(void)viewDidLoad
{
        
    [super viewDidLoad];
}

-(void)start
{
    [_waiting startAnimating];
    [__delegate waitStarted:self];
}

-(void)insertView:(id)viewToInsertInto
{
    _containor = viewToInsertInto;
    
    [_containor addSubview:self.view];
    [_containor bringSubviewToFront:self.view];
}

- (void)didReceiveMemoryWarning
{
    // Releases the view if it doesn't have a superview.
    [super didReceiveMemoryWarning];
    
    // Release any cached data, images, etc that aren't in use.
}

#pragma mark - View lifecycle

/*
// Implement loadView to create a view hierarchy programmatically, without using a nib.
- (void)loadView
{
}
*/

/*
// Implement viewDidLoad to do additional setup after loading the view, typically from a nib.
- (void)viewDidLoad
{
    [super viewDidLoad];
}
*/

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
