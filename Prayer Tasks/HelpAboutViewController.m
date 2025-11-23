//
//  HelpAboutViewController.m
//  Guided Cal
//
//  Created by Issam Qadan on 5/30/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import "HelpAboutViewController.h"
#define HELP_INFO @"Guided Calendar 1.4 &(Build: 1598) December 2012;Developed and Designed& Issam Qadan (IQMobSoft, LLC); &© 2012 IQMobSoft, LLC All Rights Reserved"

@interface HelpAboutViewController ()

@end

@implementation HelpAboutViewController

@synthesize HelpInfo, btnDone, iconImgView, topBar, helpAboutInfo;

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) 
    {
        self.helpAboutInfo = [HELP_INFO componentsSeparatedByString:@";"];
        // Custom initialization
    }
    return self;
}

- (void)viewDidLoad
{
    [super viewDidLoad];
    self.HelpInfo.backgroundColor = [UIColor clearColor];
    self.view.backgroundColor = [UIColor whiteColor];//[Shared getBGColor];
    self.topBar.tintColor = [Shared getBGColor];
    self.btnDone.tintColor = [Shared getBGColor];
    self.HelpInfo.backgroundColor = [UIColor clearColor];
    
    self.HelpInfo.separatorColor = [Shared getBGColor];
    self.HelpInfo.separatorStyle = UITableViewCellSeparatorStyleSingleLine;
    
    self.HelpInfo.frame = CGRectMake(13, [Shared getScreenHeight] -(151+44+20) , 293, 151);
    
        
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
    [self dismissModalViewControllerAnimated:YES];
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
    // Return YES for supported orientations
    return (interfaceOrientation == UIInterfaceOrientationPortrait);
}

#pragma mark - Table view data source

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
    
    // Return the number of sections.
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    
    // Return the number of rows in the section.
    return [self.helpAboutInfo count];
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    if (indexPath.row==2)
    {
        return 33.0f;
    }
    else 
    {
        return 50.0f;
    }
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *CellIdentifier = @"Cell";
    
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    if (cell == nil) 
    {
        cell = [[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:CellIdentifier] autorelease];
        cell.backgroundColor = [UIColor whiteColor];//[[Shared getBGDarkColor] colorWithAlphaComponent:0.25f];
        cell.selectionStyle = UITableViewCellSelectionStyleBlue;
        cell.textLabel.backgroundColor = [UIColor clearColor];
        cell.detailTextLabel.backgroundColor = [UIColor clearColor];
        //cell.detailTextLabel.textAlignment = UITextAlignmentRight;
    }
    
    NSArray *cellRowInfo = [[self.helpAboutInfo objectAtIndex:indexPath.row] componentsSeparatedByString:@"&"];
    
    if (indexPath.row==2)
    {
        cell.textLabel.text = [cellRowInfo objectAtIndex:1];
        cell.textLabel.textColor = [UIColor blackColor];//[[Shared getTXTColor] colorWithAlphaComponent:0.5f];
        cell.textLabel.shadowColor = [UIColor lightGrayColor];////[Shared getBGColor];
        cell.textLabel.font =[UIFont fontWithName:@"Helvetica-Oblique" size:12.0f];
        cell.textLabel.textAlignment = UITextAlignmentCenter;
        //cell.detailTextLabel.text = [cellRowInfo objectAtIndex:1];        
    }
    else 
    {
        cell.textLabel.textColor = [UIColor blackColor];//[Shared getTXTColor];
        cell.textLabel.text = [cellRowInfo objectAtIndex:0];
        cell.detailTextLabel.text = [cellRowInfo objectAtIndex:1];
    }
        // Configure the cell...
    
    return cell;
}

/*
 // Override to support conditional editing of the table view.
 - (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath
 {
 // Return NO if you do not want the specified item to be editable.
 return YES;
 }
 */

/*
 // Override to support editing the table view.
 - (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath
 {
 if (editingStyle == UITableViewCellEditingStyleDelete) {
 // Delete the row from the data source
 [tableView deleteRowsAtIndexPaths:[NSArray arrayWithObject:indexPath] withRowAnimation:UITableViewRowAnimationFade];
 }   
 else if (editingStyle == UITableViewCellEditingStyleInsert) {
 // Create a new instance of the appropriate class, insert it into the array, and add a new row to the table view
 }   
 }
 */

/*
 // Override to support rearranging the table view.
 - (void)tableView:(UITableView *)tableView moveRowAtIndexPath:(NSIndexPath *)fromIndexPath toIndexPath:(NSIndexPath *)toIndexPath
 {
 }
 */

/*
 // Override to support conditional rearranging of the table view.
 - (BOOL)tableView:(UITableView *)tableView canMoveRowAtIndexPath:(NSIndexPath *)indexPath
 {
 // Return NO if you do not want the item to be re-orderable.
 return YES;
 }
 */

#pragma mark - Table view delegate

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    if (indexPath.row==2) return;
    NSString *address=@"";
    NSString *title = @"";
    switch (indexPath.row) 
    {
        case 0:
        {
            address = @"http://guidedcalendar.wordpress.com";
            title = @"Guided Calendar Page";
            break;
        }
            
        case 1:
        {
            address = @"http://www.iqadan.com";
            title = @"IQMobSoft, LLC";
            break;
        }
    }
    WebViewController *webView = [[WebViewController alloc] initWithNibName:@"WebViewController" bundle:nil];
    webView.address = address;
    webView.pageTitle = title;
    [self presentModalViewController:webView animated:YES];
    //[webView release];
    
    // Navigation logic may go here. Create and push another view controller.
    /*
     <#DetailViewController#> *detailViewController = [[<#DetailViewController#> alloc] initWithNibName:@"<#Nib name#>" bundle:nil];
     // ...
     // Pass the selected object to the new view controller.
     [self.navigationController pushViewController:detailViewController animated:YES];
     [detailViewController release];
     */
}

@end
