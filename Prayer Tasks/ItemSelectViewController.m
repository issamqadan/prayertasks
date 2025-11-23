//
//  ItemSelectViewController.m
//  Guided Cal
//
//  Created by Issam Qadan on 11/30/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import "ItemSelectViewController.h"
#import "SettingUpViewController.h"

static int UINAVIGATION_PUSHED=1;
static int UINAVIGATION_POPPED=-1;


@implementation ItemSelectViewController
@synthesize autoSelectValue, bSettingsIsCurrentParent, bTopItemIsCustomize, bRemoveTopBar, bLocationDisplayMode, bReadOnly, topBar, bNav, tag, TableView, choices, selection, delegate, msg, lblMsg, curCell, switchCaption, switchValue;

-(void)dealloc
{
    [self.topBar release];
    [self.TableView release];
    [self.choices release];
    [self.msg release];
    [self.lblMsg release];
    [self.curCell release];
    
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

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil withChoices:(NSMutableArray *)inChoices andWithMsg:(NSString *)inMsg
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) 
    {
        // Custom initialization
        self.choices = inChoices;
        self.msg = inMsg;
        self.switchCaption = @"";
    }
    return self;
}

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil withAutoSwitch:(NSString *)inWwitchCaption andWithSwitchValue:(BOOL) inSwitchValue withChoices:(NSMutableArray *)inChoices andWithMsg:(NSString *)inMsg andWithAutoSelectValue:(int)inAutoSelect
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) 
    {
        // Custom initialization
        self.choices = inChoices;
        self.msg = inMsg;
        self.switchValue = inSwitchValue;
        self.switchCaption = inWwitchCaption;
        self.autoSelectValue = inAutoSelect;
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
    
    _viewControllersStackCount = [[self.navigationController viewControllers] count];
    
    if (self.TableView==nil)
    {
    
        self.TableView = [[UITableView alloc] initWithFrame:CGRectMake(0, 0, 320, [Shared getScreenHeight]-20)
                                                  style:UITableViewStyleGrouped];
        self.TableView.backgroundView = nil;
        self.TableView.backgroundColor = self.bLocationDisplayMode?[UIColor clearColor]:[UIColor groupTableViewBackgroundColor];
        [self.view addSubview:self.TableView];
    }
    // Do any additional setup after loading the view from its nib.
    self.TableView.dataSource = self;
    self.TableView.delegate = self;
    
    if (self.bLocationDisplayMode)
    {
        //self.TableView.backgroundColor = [UIColor clearColor];
        self.TableView.backgroundColor = [UIColor clearColor];
        UILabel *lbl = [[UILabel alloc] initWithFrame:self.topBar.frame];
        lbl.backgroundColor = [UIColor clearColor];
        lbl.textAlignment = UITextAlignmentCenter;
        lbl.font =  [UIFont fontWithName:@"Helvetica-Bold" size:22.0f];
        lbl.text = @"Current Location";
        lbl.textColor = [UIColor whiteColor];
        [self.view addSubview:lbl];
        [lbl release];
        
        //self.view.backgroundColor = [UIColor blackColor];
    }
    else 
    {
        self.lblMsg.text = self.msg;
    }
    
    if (self.bRemoveTopBar)
    {
        [self.topBar removeFromSuperview];
    }
    
    float y_loc = 0.0f;
    float tableHeight = 0.0f;
    
    BOOL _bWithMsg = [self.msg length]>0;
    
    
    if (!self.bRemoveTopBar) // not effiecient but just to make sure in case multiple load
    {
        if (!_bWithMsg)
        {
            y_loc=44.0f;
            tableHeight=416.0f;
        }
        else 
        {
            y_loc=88.0f;
            tableHeight = 370.0f;
        }
    }
    else 
    {
        if (_bWithMsg)
        {
            y_loc=44.0f;
            tableHeight = 370.0f;
        }
        else 
        {
            y_loc=0.0f;
            tableHeight = 460.0f;
        }
        
    }
    self.TableView.frame = CGRectMake(0, 44, 320, [Shared getScreenHeight]- (44+20));//CGRectMake(0, y_loc, 320, tableHeight);
    self.topBar.tintColor = [Shared getCommonColor];
    
    int i=[self.navigationController.viewControllers indexOfObject:self];
    
    NSLog(@"class type %@", [[self.navigationController.viewControllers objectAtIndex:i-1 ] class]);
    
    self.bSettingsIsCurrentParent = [[self.navigationController.viewControllers objectAtIndex:i-1 ] isKindOfClass:[SettingUpViewController class]];
    
    if (self.bSettingsIsCurrentParent)
    {
        NSLog(@"DUDE!!!!");
        
        self.lblMsg.textColor = [Shared getTXTColor];
        self.view.backgroundColor=[Shared getBGColor];
        self.TableView.backgroundColor = [Shared getBGColor];
        self.TableView.separatorColor = [Shared getBorderColor];
        self.TableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    }
    else
    {
        self.TableView.backgroundView = nil;
        self.TableView.backgroundColor =[UIColor groupTableViewBackgroundColor];
    }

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
    
    if (!_bDoneIsTapped && [self isPushedOrPopped]==UINAVIGATION_POPPED)
    {
        if (_viewControllersStackCount > [[self.navigationController viewControllers] count])
        {
            [self.delegate itemSelected:self withItemIndexSelected:self.selection];
        }
    }
}

- (void)viewDidDisappear:(BOOL)animated
{
    [super viewDidDisappear:animated];
}

-(int)isPushedOrPopped
{
    if (_viewControllersStackCount > [[self.navigationController viewControllers] count])
    {
        return UINAVIGATION_POPPED;
    }
    else if (_viewControllersStackCount < [[self.navigationController viewControllers] count])
    {
        return UINAVIGATION_PUSHED;
    }
    else 
    {
        return 0;
    }
}

//getCustomCalculationLine
-(void)updateCustomValues:(CustomeAnglesViewController *)controller
{
    [self.choices replaceObjectAtIndex:[self.choices count]-1 withObject:[CalculationMethod getCustomCalculationLine]];
    
    [self updateCustomValue:nil];
}

-(void)updateCustomValue:(id)sender
{
    NSIndexPath *indexPath = [NSIndexPath indexPathForRow:[self.choices count]-1 inSection:1];
    
    
    [self.TableView beginUpdates];
    [self.TableView reloadRowsAtIndexPaths:[[NSArray alloc] initWithObjects:indexPath, nil] withRowAnimation:UITableViewRowAnimationNone];
    [self.TableView endUpdates];
    
}

#pragma mark - Table view data source

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
#warning Potentially incomplete method implementation.
    // Return the number of sections.
    if ([self.switchCaption length]>0)
    {
        return 2;
    }
    else 
    {
        return 1;
    }
    
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
#warning Incomplete method implementation.
    // Return the number of rows in the section.
    if ([self.switchCaption length]>0)
    {
        if (section==0)
        {
            return 1;
        }
        else if (section==1)
        {
            return [self.choices count];
        }
    }
    else 
    {
        return [self.choices count];
    }
    
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *CellIdentifier = @"Cell";
    
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    int choicesSection=([self.switchCaption length]>0)?1:0;
    UITableViewCellSelectionStyle selStype = UITableViewCellSelectionStyleGray;
    
    if (cell == nil) 
    {
        cell = [[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:CellIdentifier] autorelease];
                
        if (self.bReadOnly)
        {
            cell.backgroundColor = [Shared getBGDarkColor];
            cell.textLabel.textColor = [Shared getTXTColor];
            cell.selectionStyle = UITableViewCellSelectionStyleNone;
            //cell.backgroundColor = [UIColor clearColor];
            //cell.textLabel.textColor = [UIColor lightGrayColor];
            //cell.textLabel.textAlignment = UITextAlignmentCenter;
        }
        else if (self.bSettingsIsCurrentParent)
        {
            cell.backgroundColor = [Shared getBGDarkColor];
            cell.textLabel.textColor = [Shared getTXTColor];
            selStype = UITableViewCellSelectionStyleGray;//
            //cell.selectionStyle = UITableViewCellSelectionStyleGray;
        }
        
        if (choicesSection==indexPath.section)
        {
            if (indexPath.row==[self.choices count]-1 && bTopItemIsCustomize)
            {
                //cell.accessoryView = nil;
                cell.accessoryType = UITableViewCellAccessoryDetailDisclosureButton;
            }
            /*
            if (indexPath.row==self.selection && !self.bReadOnly)
            {
                cell.accessoryType = UITableViewCellAccessoryCheckmark;
            }
            else if (indexPath.row==[self.choices count]-1 && bTopItemIsCustomize)
            {
                cell.accessoryView = nil;
                cell.accessoryType = UITableViewCellAccessoryDetailDisclosureButton;
            }
            else 
            {
                cell.accessoryType = UITableViewCellAccessoryNone;
            }
             */
        }
        else 
        {
            if ([self.switchCaption length]>0 && indexPath.section==0)
            {
                UISwitch *autoOnOff = [[UISwitch alloc] initWithFrame:CGRectMake(0, 0,0, 0)];
                
                /*[autoOnOff addTarget:self
                              action:@selector(turnOnOff:) 
                    forControlEvents:UIControlEventValueChanged];*/
                
                cell.accessoryView = autoOnOff;
                
                [autoOnOff release];
            }
        }
    }
    
    
    if ([self.switchCaption length]>0)
    {
        //choicesSection = 1;
        if (indexPath.section==0)
        {
            UISwitch *autoOnOff = (UISwitch *)cell.accessoryView;
            
            autoOnOff.on = self.switchValue;
            cell.textLabel.text =[[self.switchCaption componentsSeparatedByString:@":"] objectAtIndex:0];
            cell.detailTextLabel.text = [[self.switchCaption componentsSeparatedByString:@":"] objectAtIndex:1];
            
            cell.selectionStyle=self.switchValue?UITableViewCellSelectionStyleNone:selStype;
            
            [(UISwitch *)cell.accessoryView addTarget:self
											   action:@selector(enableDisableAuto:)
									 forControlEvents:UIControlEventValueChanged];
            
           /* [(UISwitch *)cell.accessoryView addTarget:self
                                               action:@selector(turnOnOff:)
                                     forControlEvents:UIControlEventValueChanged];*/
            
        }
    }
        
    if (choicesSection==indexPath.section)
    {
    
        NSArray *txtComponents = [[self.choices objectAtIndex:indexPath.row] componentsSeparatedByString:@":"];
        
        if ([txtComponents count]==2)
        {
            cell.textLabel.text = [txtComponents objectAtIndex:0];
            cell.detailTextLabel.text = [txtComponents objectAtIndex:1];
        }
        else 
        {
            cell.textLabel.text = [self.choices objectAtIndex:indexPath.row];
        }
    
        
         if (indexPath.row==self.selection && !self.bReadOnly)
         {
             if (bTopItemIsCustomize)
             {
                 if (self.selection!=[self.choices count]-1)
                 {
                     cell.accessoryType = UITableViewCellAccessoryCheckmark; 
                 }
             }
             else 
             {
                cell.accessoryType = UITableViewCellAccessoryCheckmark; 
             }
                          
         }
         else if (indexPath.row==[self.choices count]-1 && bTopItemIsCustomize)
         {
             cell.accessoryView = nil;
             cell.accessoryType = UITableViewCellAccessoryDetailDisclosureButton;
             
             /*if (self.selection==[self.choices count]-1)
             {
                 cell.backgroundColor = [Shared getPickedCellColor];
             }*/
         }
         else 
         {
             cell.accessoryType = UITableViewCellAccessoryNone;
         }
        
        if (bTopItemIsCustomize)
        {
            if (self.selection == indexPath.row && indexPath.row == [self.choices count]-1) // top selected and customized
            {
                cell.backgroundColor = [Shared getPickedCellColor];
            }
            else 
            {
                //cell.backgroundColor = [UIColor clearColor];
            }
        }
        
        //[cell sete];
    }
    
    
        // Configure the cell...
    
    return cell;
}

-(void)enableDisableAuto:(id)sender
{
    UISwitch *autoOnOff=sender;
    self.switchValue = autoOnOff.on;
    
    if (self.switchValue)
    {
        self.selection = self.autoSelectValue;
    }
    
    [self.delegate switchChanged:self withSwitchValue:self.switchValue];
    
    [self.TableView reloadData];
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
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    int choicesSection=([self.switchCaption length]>0)?1:0;
    
    if (self.bReadOnly || (choicesSection==1 && indexPath.section==0) || (choicesSection==1 && self.switchValue== YES)) return;
    NSIndexPath *preIndex = [NSIndexPath indexPathForRow:self.selection inSection:choicesSection];
    UITableViewCell *prevSelection = [tableView cellForRowAtIndexPath:preIndex];
    
    if (prevSelection.accessoryType==UITableViewCellAccessoryCheckmark)
    {
        prevSelection.accessoryType = UITableViewCellAccessoryNone;
    }
    
    if (self.bTopItemIsCustomize && preIndex.row==[choices count]-1)
    {
        prevSelection.backgroundColor =[Shared getBGDarkColor];
    }
    else 
    {
       
    }
    
    self.selection = indexPath.row;
    UITableViewCell *cell = [tableView cellForRowAtIndexPath:indexPath];
    
    if (self.bTopItemIsCustomize && self.selection == [choices count]-1)
    {
        cell.backgroundColor = [Shared getPickedCellColor];
        //[tableView deselectRowAtIndexPath:indexPath animated:NO];
    }
    else 
    {
        cell.accessoryType = UITableViewCellAccessoryCheckmark;
        
    }
    
}

- (void)tableView:(UITableView *)tableView accessoryButtonTappedForRowWithIndexPath:(NSIndexPath *)indexPath 
{    
    //[tableView reloadRowsAtIndexPaths:[NSArray arrayWithObject:indexPath] withRowAnimation:UITableViewRowAnimationNone];
    //[tableView selectRowAtIndexPath:indexPath animated:NO scrollPosition:UITableViewScrollPositionNone];
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    
    if (self.switchValue) return;
    
    self.selection = indexPath.row;
    
    if (self.bTopItemIsCustomize && selection == [choices count]-1)
    {
        [self.delegate itemSelectedForCustom:self];
    }
    
}

-(IBAction)pressDone:(id)sender
{
    _bDoneIsTapped = YES;
    //[self dismissModalViewControllerAnimated:YES];   
    if (bNav)
    {
        [self.navigationController popViewControllerAnimated:YES];
    }
    else
    {
        [self dismissModalViewControllerAnimated:YES];
    }
    [self.delegate itemSelected:self withItemIndexSelected:self.selection];
}

-(IBAction)pressCancel:(id)sender
{
    _bDoneIsTapped = NO;
    [self.delegate itemSelectionCancelled:self];
    
    if (bNav)
    {
        [self.navigationController popViewControllerAnimated:YES];
    }
    else
    {
        [self dismissModalViewControllerAnimated:YES];
    }
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation
{
    // Return YES for supported orientations
    return (interfaceOrientation == UIInterfaceOrientationPortrait);
}

@end
