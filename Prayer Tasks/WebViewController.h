//
//  WebViewController.h
//  Guided Cal
//
//  Created by Issam Qadan on 6/3/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface WebViewController : UIViewController<UIWebViewDelegate>

@property (retain, nonatomic) IBOutlet UIWebView *webView;
@property (retain, nonatomic) IBOutlet UIToolbar *bottomBar;
@property (retain, nonatomic) IBOutlet UIBarButtonItem *btnDone;

@property (retain, nonatomic) IBOutlet UIActivityIndicatorView *wait;
@property (retain, nonatomic) IBOutlet UILabel *lblMsg;
@property (retain, nonatomic) IBOutlet UINavigationBar *topBar;
@property (retain, nonatomic) NSString *pageTitle;

@property (retain, nonatomic) NSString *address;

-(IBAction)tapDone:(id)sender;
@end
