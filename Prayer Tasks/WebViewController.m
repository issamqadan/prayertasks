//
//  WebViewController.m
//  Guided Cal
//
//  Created by Issam Qadan on 6/3/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import "WebViewController.h"

@interface WebViewController ()
-(void)startStopWaiting:(BOOL)start;

@end

@implementation WebViewController

@synthesize pageTitle, address, bottomBar, webView, btnDone, wait, lblMsg, topBar;

-(void)dealloc
{
    [super dealloc];
    [self.webView release];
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

-(IBAction)tapDone:(id)sender
{
    [self dismissModalViewControllerAnimated:YES];
}

- (BOOL)webView:(UIWebView *)webView shouldStartLoadWithRequest:(NSURLRequest *)request navigationType:(UIWebViewNavigationType)navigationType
{
    return true;
}
- (void)webViewDidStartLoad:(UIWebView *)webView
{
    [self startStopWaiting:YES];
}
- (void)webViewDidFinishLoad:(UIWebView *)webView
{
    [self startStopWaiting:NO];
}

-(void)startStopWaiting:(BOOL)start
{
    if (start)
    {
        [self.wait startAnimating];
    }
    else 
    {
        [self.wait stopAnimating];
    }
        
    [self.lblMsg setHidden:!start];
    [self.wait setHidden:!start];
}

- (void)webView:(UIWebView *)webView didFailLoadWithError:(NSError *)error
{
    [self.webView stopLoading];
	//[helpWebView release];
	//NSString *errorMsg = [NSString stringWithFormat:@"%@", [error localizedFailureReason]];
	//[Utils waitAkhi:[NSString stringWithFormat:@"Encountered an error: %@, check your connection please!", errorMsg] :2.0];


}



- (void)viewDidLoad
{
    [super viewDidLoad];
    self.bottomBar.tintColor = [Shared getCommonColor];
    self.topBar.tintColor = [Shared getCommonColor];
    self.topBar.topItem.title = self.pageTitle;
    
    self.lblMsg.frame = CGRectMake(129, [Shared getScreenHeight] - 54, 177, 21);
    self.wait.frame = CGRectMake(90, [Shared getScreenHeight] - 54, 20, 20);
    
    
    // Do any additional setup after loading the view from its nib.
    [self.webView loadRequest:[NSURLRequest requestWithURL:[NSURL URLWithString:self.address]]];
}

- (void)viewDidUnload
{
    [super viewDidUnload];
    [self.webView stopLoading];
    self.webView = nil;
    self.bottomBar = nil;
    self.btnDone = nil;
    self.wait = nil;
    self.lblMsg = nil;
    // Release any retained subviews of the main view.
    // e.g. self.myOutlet = nil;
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation
{
    return (interfaceOrientation == UIInterfaceOrientationPortrait);
}

@end
