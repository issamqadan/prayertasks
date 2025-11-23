//
//  mnuViewController.m
//  Guided Cal
//
//  Created by Issam Qadan on 12/3/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import "mnuViewController.h"

@implementation mnuViewController

@synthesize choices, selection, choicesTableView, delegate, bgv, choicesIcon;

-(void)dealloc
{

    [self.choices release]; 
    [self.choicesTableView release];
    [self.bgv release]; 
    [self.choicesIcon release];
    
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

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil withChoices:(NSMutableArray *)inChoices
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) 
    {
        // Custom initialization
        
        self.choices = inChoices;
        //[self.view addSubview:self.choicesTableView];
    }
    return self;
}

+(void)invokeAMenu:(NSMutableArray *)menuItems :(NSMutableArray *)menuIcons :(UIView *)containorView :(id)target
{
    mnuViewController *menu = [[mnuViewController alloc] initWithNibName:@"mnuViewController" bundle:nil withChoices:menuItems];
    UIImage *img = [UIImage imageNamed:@"coolMenu3.png"];
    menu.choicesIcon = menuIcons;
    menu.bgv.image = img;
    /*menu.choicesTableView.frame = CGRectMake(menu.choicesTableView.frame.origin.x, 
                                             menu.choicesTableView.frame.origin.y, 
                                             menu.view.frame.size.width-35, 
                                             menu.choicesTableView.frame.size.height);*/
    menu.delegate = target;
    menu.view.tag = 192;
    //menu.choicesTableView.rowHeight = 1;
    
    menu.view.layer.masksToBounds = NO;
    //self.layer.borderWidth = 1.0f;
    
    menu.view.layer.shadowColor = [UIColor blackColor].CGColor;
    menu.view.layer.shadowOpacity = 0.75;
    menu.view.layer.shadowRadius = 6.0f;
    menu.view.layer.shadowOffset = CGSizeMake(4.0f, 4.0f);
    menu.view.alpha = 0.85f;
    
    menu.view.frame = CGRectMake(5, 
                                 containorView.frame.size.height-img.size.height-35, 
                                 img.size.width, 
                                 img.size.height);
    
    [UIView beginAnimations:@"ShowMenu" context:nil];
    [UIView setAnimationDuration:0.25];
    
    menu.view.frame = CGRectMake(5, 
                                 containorView.frame.size.height-img.size.height-34, 
                                 img.size.width, 
                                 img.size.height);
    
    
    
    //menu.choicesTableView.rowHeight = 37;
    
    menu.view.alpha = 1.0f;
    
    [UIView setAnimationCurve:UIViewAnimationCurveEaseOut];
    [UIView commitAnimations];
    
    [containorView addSubview:menu.view];
    //[menu release];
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
    
    //self.choicesTableView = [[UITableView alloc] initWithFrame:CGRectMake(10, 0, self.view.frame.size.width-40, self.view.frame.size.height-10) style:UITableViewStylePlain];
    //self.choicesTableView.backgroundColor = [UIColor clearColor];
    //self.view.backgroundColor = [UIColor clearColor];
    //[self.choicesTableView setScrollEnabled:NO];
    //[self.choicesTableView setShowsHorizontalScrollIndicator:NO];
    //[self.choicesTableView setShowsVerticalScrollIndicator:NO];
    // Do any additional setup after loading the view from its nib.
    //self.view.backgroundColor = [UIColor clearColor];
    self.choicesTableView.rowHeight = 55.0f;
    //self.choicesTableView.separatorStyle = UITableViewCellSeparatorStyleSingleLineEtched;
    self.choicesTableView.separatorColor = [UIColor clearColor];
    self.choicesTableView.backgroundColor = [[UIColor alloc] initWithRed:0.95 green:0.95 blue:0.9 alpha:0.0f];
    
    //self.choicesTableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    //self.choicesTableView.separatorColor = [UIColor grayColor];
    
    //UIImageView *bgimg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"coolMenu.png"]];
    //bgimg.frame = CGRectMake(0, 0, bgimg.frame.size.width, bgimg.frame.size.height);
    
    //self.choicesTableView.dataSource = self;
    //self.choicesTableView.delegate = self;
    
    
    //self.choicesTableView.frame = bgimg.frame;
    //[self.view addSubview:bgimg];
    //[self.view addSubview:self.choicesTableView];
    //[bgimg release];
    
    //self.view.backgroundColor = [[UIColor alloc] initWithPatternImage:[UIImage imageNamed:@"coolMenu.png"]];
}

- (void)viewDidUnload
{
    [super viewDidUnload];
    // Release any retained subviews of the main view.
    // e.g. self.myOutlet = nil;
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

#pragma mark - Table view data source

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
#warning Potentially incomplete method implementation.
    // Return the number of sections.
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
#warning Incomplete method implementation.
    // Return the number of rows in the section.
    return [self.choices count];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *CellIdentifier = @"Cell";
    
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    if (cell == nil) 
    {
        cell = [[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:CellIdentifier] autorelease];
        cell.textLabel.textColor = [UIColor blackColor];//[[UIColor alloc] initWithRed:0.2 green:0.2 blue:0.3 alpha:1.0f];
        //cell.frame=CGRectMake(5,5,tableView.bounds.size.width-10,45);
        cell.selectionStyle = UITableViewCellSelectionStyleGray;
        float fontSize = indexPath.row==0?18.0f:20.0f;
        cell.textLabel.font =  [UIFont fontWithName:@"Helvetica-Bold" size:fontSize];//[UIFont systemFontOfSize:22.0f];
        cell.backgroundColor = [UIColor clearColor];//[UIColor whiteColor];//[[UIColor alloc] initWithRed:0.99 green:0.95 
        
        UIView *coverView = [[UIView alloc] initWithFrame:CGRectMake(5, 5, tableView.bounds.size.width-10, 45)];
        coverView.layer.cornerRadius= 5.0f;
        coverView.layer.borderColor = [UIColor lightGrayColor].CGColor;
        coverView.layer.borderWidth = 0.5f;
        coverView.backgroundColor =[UIColor whiteColor];//[[UIColor alloc] initWithRed:0.9 green:0.9 blue:0.9 alpha:1.0f];// [UIColor whiteColor];
        coverView.userInteractionEnabled = NO;
        cell.backgroundView = coverView;
        [coverView release];
                             
    }
    
    cell.textLabel.text = [NSString stringWithFormat:@"%@", [self.choices objectAtIndex:indexPath.row]];
    cell.imageView.image = [UIImage imageNamed:[self.choicesIcon objectAtIndex:indexPath.row]];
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
    // Navigation logic may go here. Create and push another view controller.
    /*
     <#DetailViewController#> *detailViewController = [[<#DetailViewController#> alloc] initWithNibName:@"<#Nib name#>" bundle:nil];
     // ...
     // Pass the selected object to the new view controller.
     [self.navigationController pushViewController:detailViewController animated:YES];
     [detailViewController release];
     */
    self.selection = indexPath.row;
    [self.delegate itemSelected:self withItemIndexSelected:self.selection];
    //[self.view removeFromSuperview];
    // [self dismissModalViewControllerAnimated:YES];
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation
{
    // Return YES for supported orientations
    return (interfaceOrientation == UIInterfaceOrientationPortrait);
}
@end

