//
//  InviteContactViewController.m
//  Guided Cal
//
//  Created by Issam Qadan on 5/31/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import "InviteContactViewController.h"

@interface InviteContactViewController ()

@end

@implementation InviteContactViewController

@synthesize delegate, txt, topBar, btnDone, btnCancel, _contact;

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
    [self.txt becomeFirstResponder];
    self.topBar.tintColor = [Shared getCommonColor];
    self.txt.text = _contact;
    //self.navigationController.toolbarHidden = NO;
    // Do any additional setup after loading the view from its nib.
}

- (void)viewDidUnload
{
    [super viewDidUnload];
    
    // Release any retained subviews of the main view.
    // e.g. self.myOutlet = nil;
}

-(IBAction)tapDone:(id)sender
{
    _contact = self.txt.text;
    [self.delegate textEntered:self];
    [self.navigationController popViewControllerAnimated:YES];
    
}
-(IBAction)tapCancel:(id)sender
{
    [self.navigationController popViewControllerAnimated:YES];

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
    return (interfaceOrientation == UIInterfaceOrientationPortrait);
}

@end
