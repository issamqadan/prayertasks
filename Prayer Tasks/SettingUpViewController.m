//
//  SettingUpViewController.m
//  Prayer Tasks
//
//  Created by Issam S Qadan on 10/5/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "SettingUpViewController.h"
#import "CustomeAnglesViewController.h"
#import "WebViewController.h"

static int TAG_CALCMETHOD=6001;
static int TAG_MATHHAB=6002;
static int TAG_UPDATE_LOC=6003;
static int TAG_LANGUAGE_SEL=6004;
static int TAG_DLS=6005;

#define ACTIONSHEET_MSG @"Changing the %@ will invalidate existing Prayer Events that are linked to the current %@, are you sure you want to proceed?"
#define DLS_LIST @"Auto:On:Off"
#define MATHHAB_LIST @"Shafi, Maliki, Hanbali:Hanafi"
@interface SettingUpViewController()
-(void)invokeActionSheetWithMsg:(NSString *)msg withTag:(int)tag;
@end

@implementation SettingUpViewController
@synthesize bNeedToRefresh, settingsTable, delegate;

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
    
    self.bNeedToRefresh = NO;
    
    UIBarButtonItem *doneBtn = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemDone target:self action:@selector(pressDone:)];
    self.navigationItem.rightBarButtonItem = doneBtn;
    [doneBtn release];
    
    //self.view.backgroundColor =[Shared getBGLightColor];//[UIColor viewFlipsideBackgroundColor];//[Shared getNiceBlueDark];
    self.settingsTable.backgroundColor = [Shared getBGColor];////[Shared getNiceBlueDark];
    self.settingsTable.separatorColor = [Shared getBorderColor];//[Shared getBGLightColor];
    self.settingsTable.separatorStyle = UITableViewCellSeparatorStyleSingleLine;
    
    SavedSettings *settings = [Shared getSettings];
    _activeCustomFajr = settings._customFajrAngle;
    _activeCustomIsha = settings._customIshaAngle;
    
    // Do any additional setup after loading the view from its nib.
}

-(void)pressDone:(id)sender
{
    [self.navigationController popViewControllerAnimated:YES];
    [self.delegate applySettings:self];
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

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation
{
    // Return YES for supported orientations
    return (interfaceOrientation == UIInterfaceOrientationPortrait);
}

#pragma mark - Table view data source

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
    
    // Retu1n the number of sections.
    return 4;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section
{
    return 40;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    
    // Return the number of rows in the section.
    if (section==0)
    {
        return 1;
    }
    else if (section==1)
    {
        return 5;
    }
    else if (section == 2)
    {
        return 4;
    }
    else if (section==3)
        return 1;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section
{
    NSString *titleText= @"";
    switch (section) 
    {
        case 0:
            titleText= @"General";
            break;
            
        case 1:
            titleText= @"Location and Prayer Times";
            break;
            
        case 2:
            titleText= @"Help and general information";
            break;
            
        case 3:
            titleText= @"Utilities";
            break;
            
        default:
            break;
    }
    
    UILabel *lbl = [[UILabel alloc] initWithFrame:CGRectMake(15, 10, 300, 30)];
    lbl.backgroundColor = [UIColor clearColor];
    lbl.text = titleText;
    lbl.textColor = [Shared getBGLightColor];
    lbl.shadowColor = [Shared getBGDarkColor];
    lbl.font = [UIFont fontWithName:@"Helvetica-Bold" size:18.0f];
    
    UIView *viewHeader = [[UIView alloc] initWithFrame:lbl.frame];
    [viewHeader addSubview:lbl];
    [lbl release];
    return viewHeader;
                    
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *CellIdentifier = @"Cell";
    
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    if (cell == nil) 
    {
        cell = [[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:CellIdentifier] autorelease];
        
        cell.backgroundColor =[Shared getBGDarkColor];// [Shared getBGDarkColor];
        cell.textLabel.textColor = [Shared getTXTColor];
        cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
        cell.selectionStyle = UITableViewCellSelectionStyleGray;
        cell.accessoryView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"discolosure.png"]];
        cell.textLabel.font = [UIFont fontWithName:@"Helvetica-Bold" size:16.0f];
    }
    
    cell.detailTextLabel.text = @"";
    cell.textLabel.text = @"";
    cell.imageView.image = nil;
    
    switch (indexPath.section) 
    {
        case 0:
        {
            if (indexPath.row==0)
            {
                cell.textLabel.text = @"Prayer times title language";
                cell.imageView.image = [UIImage imageNamed:@"appearanceArabicEnglish.png"];
            }
            //else if (indexPath.row==1)
            //{
            //    cell.textLabel.text = @"Prayer Events options";
            //}
            break;
        }
            
        case 1:
        {
            if (indexPath.row==0)
            {
                cell.textLabel.text = @"Update to curent Location";
                cell.imageView.image = [UIImage imageNamed:@"CurrLoc.png"];
                
            }
            else if (indexPath.row==1)
            {
                cell.textLabel.text = @"Show current location";
                cell.detailTextLabel.text = [[Shared getLocationInfoArray] objectAtIndex:0];
                cell.imageView.image = [UIImage imageNamed:@"showLoc.png"];
            }
            else if (indexPath.row==2)
            {
                cell.textLabel.text = @"Prayer Calculation Method";
                cell.imageView.image = [UIImage imageNamed:@"calMethod.png"];
                //PrayerFactory *pf = [Shared getActivePrayerFactory];
                cell.detailTextLabel.text = [[CalculationMethod getCalculationMethodNames] objectAtIndex:[Shared getSettings]._calculationMethod];//[[CalculationMethod getCalculationMethodNames] objectAtIndex:pf.prayer.calcMethod];
            }
            else if (indexPath.row==3)
            {
                PrayerFactory *pf = [Shared getActivePrayerFactory];
                cell.textLabel.text = @"Asr Calculation Method";
                NSArray *mathhabList = [MATHHAB_LIST componentsSeparatedByString:@":"];
                cell.imageView.image = [UIImage imageNamed:@"asrCalc.png"];
                SavedSettings *_settings = [Shared getSettings];
                cell.detailTextLabel.text = [mathhabList objectAtIndex:_settings._mathhab-1];//pf.prayer.mathhab==1?@"Shafi, Maliki, Hanbali":@"Hanafi";
            }
            else if (indexPath.row==4)
            {
                //PrayerFactory *pf = [Shared getActivePrayerFactory];
                cell.textLabel.text = @"Daylight savings";
                //NSArray *mathhabList = [MATHHAB_LIST componentsSeparatedByString:@":"];
                cell.imageView.image = [UIImage imageNamed:@"dlsIcon.png"];
                //SavedSettings *_settings = [Shared getSettings];
                cell.detailTextLabel.text = [[NSMutableArray arrayWithArray:[DLS_LIST componentsSeparatedByString:@":"]] objectAtIndex:[Shared getSettings].dlsState];//[mathhabList objectAtIndex:_settings._mathhab-1];//pf.prayer.mathhab==1?@"Shafi, Maliki, Hanbali":@"Hanafi";
            }
            
            break;
        }
        
        case 2:
        {
            if (indexPath.row==0)
            {
                cell.textLabel.text = @"About";
                cell.imageView.image = [UIImage imageNamed:@"helpAboutIcon.png"];
            }
            else if (indexPath.row==1)
            {
                cell.textLabel.text = @"Help";
                cell.imageView.image = [UIImage imageNamed:@"helpIcon.png"];
            }
            else if (indexPath.row==2)
            {
                cell.textLabel.text = @"known issues (Please read)";
                cell.imageView.image = [UIImage imageNamed:@"knownIssuesIcon.png"];
            }
            else if (indexPath.row==3)
            {
                cell.textLabel.text = @"Annoucements";
                cell.imageView.image = [UIImage imageNamed:@"annoucement.png"];
            }
            break;
        }
            
        case 3:
        {
            cell.textLabel.text = @"Delete unwanted events";
            cell.imageView.image = [UIImage imageNamed:@"deleteIcon.png"];
            break;
        }
        
            
        default:
            break;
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
    // Navigation logic may go here. Create and push another view controller.
    /*
     <#DetailViewController#> *detailViewController = [[<#DetailViewController#> alloc] initWithNibName:@"<#Nib name#>" bundle:nil];
     // ...
     // Pass the selected object to the new view controller.
     [self.navigationController pushViewController:detailViewController animated:YES];
     [detailViewController release];
     */
    int section = indexPath.section;
    
    switch (section) 
    {
        case 3:
        {
            [self.delegate deleteUnwatedEvents:self];
            [self.navigationController popViewControllerAnimated:YES];
            break;
        }   
        case 0:
        {
            if (indexPath.row==0)
            {
                _initialLanguageSelection = [Shared getSettings]._prayerNamesDisplayOptions==0?3:[Shared getSettings]._prayerNamesDisplayOptions-1;
                
                NSString *languageOptions = @"English,English Arabic titles,العربية,العربية + English,العربية + English Arabic titles";
                
                ItemSelectViewController *languageSelection = [[ItemSelectViewController alloc] initWithNibName:@"ItemSelectViewController" 
                                                                                                      bundle:nil 
                                                                                                 withChoices:[[NSMutableArray alloc] initWithArray: [languageOptions componentsSeparatedByString:@","]] 
                 
                                                                                                     andWithMsg:@""];
                
                languageSelection.bNav = YES;
                languageSelection.selection = _initialLanguageSelection;
                languageSelection.delegate = self;
                languageSelection.bRemoveTopBar=YES;
                languageSelection.tag = TAG_LANGUAGE_SEL;
                [self.navigationController pushViewController:languageSelection
                                                     animated:YES];
                
                [languageSelection release];


            }
            else if (indexPath.row==1)
            {
                
            }
            break;
        }
        case 1:
        {
            if (indexPath.row==0) 
            {
                [self invokeActionSheetWithMsg:[NSString stringWithFormat:ACTIONSHEET_MSG, @"Current Location", @"Location"] withTag:TAG_UPDATE_LOC];
                //[self.delegate getCurrentLocation:self];
            }
            else if (indexPath.row==1)
            {
                //[self.delegate showCurrentLocation:self];
                NSMutableArray *locArr = [[NSMutableArray alloc] initWithArray:[Shared getLocationInfoArray]];
                //;
                
                ItemSelectViewController *locationInfoVC = [[ItemSelectViewController alloc] initWithNibName:@"ItemSelectViewController" 
                                                                                                      bundle:nil 
                                                                                                 withChoices:locArr 
                                                                                                  andWithMsg:@""];
                locationInfoVC.bLocationDisplayMode = YES;
                locationInfoVC.bNav = YES;
                locationInfoVC.bReadOnly = YES;
                locationInfoVC.bRemoveTopBar=YES;
                //locationInfoVC.TableView.backgroundColor= [UIColor clearColor];
                [self.navigationController pushViewController:locationInfoVC
                                                     animated:YES];
                
                [locationInfoVC release];
                
                //PrayerFactory *pf = [Shared get
                /*ItemSelectViewController *repeatSelect = [[ItemSelectViewController alloc] initWithNibName:@"ItemSelectViewController" bundle:nil withChoices:self.repeatOptions andWithMsg:@"Pick the repeat option for this event"];
                repeatSelect.delegate = self;
                repeatSelect.selection = self.pickedRepeatOption;
                repeatSelect.bNav = YES;
                repeatSelect.tag = TAG_SELECTVC_REPEAT;
                repeatSelect.view.backgroundColor = [UIColor groupTableViewBackgroundColor];
                //[self presentModalViewController:repeatSelect animated:YES];
                [self.navigationController pushViewController:repeatSelect
                                                     animated:YES];
                
                [repeatSelect release];*/
            }
            else if (indexPath.row==2)
            {
                NSArray *locInfo = [Shared getLocationInfoArray];
                NSMutableArray *calcMethods = [[NSMutableArray alloc] initWithArray:[CalculationMethod getCalculationMethodNames]];
                SavedSettings *_settings = [Shared getSettings];
                
                /*[calcMethods addObject:[NSString stringWithFormat:@"Custom:(Fajr Angle %.1f°, Isha Angle %.1f°)", _settings._customFajrAngle, _settings._customIshaAngle]];*/
                //;
                //- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil withAutoSwitch:(NSString *)inWwitchCaption andWithSwitchValue:(BOOL) inSwitchValue withChoices:(NSMutableArray *)inChoices andWithMsg:(NSString *)inMsg
                
                NSString *_msg = [NSString stringWithFormat:@"Calculation Method for \n%@", [locInfo objectAtIndex:0]];
                
                //int autoSelectValue = [Shared getCalMethodForCurrentLocation:NO];
                
                ItemSelectViewController *calcMethodOptions = [[ItemSelectViewController alloc] initWithNibName:@"ItemSelectViewController" 
                                                                                                         bundle:nil 
                                                                                                 withAutoSwitch:@"Auto Select:Based on location"  
                                                                                             andWithSwitchValue:!_settings._notAutopickCalcMethod 
                                                                                                    withChoices:calcMethods 
                                                                                                     andWithMsg:@"" 
                                                                                         andWithAutoSelectValue:[Shared getCalMethodForCurrentLocation:NO]];
                //calcMethodOptions.bReadOnly = YES;
                //PrayerFactory *pf = [Shared getActivePrayerFactory];
                calcMethodOptions.selection = _settings._calculationMethod;
                calcMethodOptions.bNav = YES;
                calcMethodOptions.delegate = self;
                calcMethodOptions.bTopItemIsCustomize = YES;
                calcMethodOptions.bRemoveTopBar = YES;
                calcMethodOptions.tag = TAG_CALCMETHOD;
                [self.navigationController pushViewController:calcMethodOptions
                                                     animated:YES];
                
                [calcMethodOptions release];
                
            }
            else if (indexPath.row==3)
            {
                ItemSelectViewController *selectMathhab = 
                [[ItemSelectViewController alloc] initWithNibName:@"ItemSelectViewController" 
                                                           bundle:nil 
                                                      withChoices:[NSMutableArray arrayWithArray:[MATHHAB_LIST 
                                                                                        componentsSeparatedByString:@":"]] 
                                                       andWithMsg:@""];
                selectMathhab.delegate = self;
                selectMathhab.selection = [Shared getSettings]._mathhab-1;//[Shared getActivePrayerFactory].prayer.mathhab-1;
                selectMathhab.bRemoveTopBar=YES;
                selectMathhab.tag = TAG_MATHHAB;
                [self.navigationController pushViewController:selectMathhab animated:YES];
                [selectMathhab release];
    
                
            }
            else if (indexPath.row==4)
            {
                ItemSelectViewController *selectDLS = [[ItemSelectViewController alloc] initWithNibName:@"ItemSelectViewController"
                                                                                                 bundle:nil
                                                                                            withChoices:[NSMutableArray arrayWithArray:[DLS_LIST componentsSeparatedByString:@":"]]
                                                                                             andWithMsg:@""];
                selectDLS.delegate = self;
                SavedSettings *_settings = [Shared getSettings];
                selectDLS.selection=_settings.dlsState;
                selectDLS.tag = TAG_DLS;
                selectDLS.bRemoveTopBar = YES;
                
                [self.navigationController pushViewController:selectDLS animated:YES];
                [selectDLS release];
            }
            //[self.navigationController popViewControllerAnimated:YES];
            break;
        }
        case 2:
        {
            if (indexPath.row==0)
            {
                HelpAboutViewController *helpAbout = [[HelpAboutViewController alloc] initWithNibName:@"HelpAboutViewController" bundle:nil];
                [self presentModalViewController:helpAbout animated:YES];
                [helpAbout release];
            }
            else if (indexPath.row==1 || indexPath.row==2 || indexPath.row==3)
            {
                WebViewController *webView = [[WebViewController alloc] initWithNibName:@"WebViewController" bundle:nil];
                
                if (indexPath.row==1)
                {
                    webView.address = @"http://guidedcalendar.wordpress.com/guided-calendar-help/";
                    webView.pageTitle = @"Help";
                }
                else if (indexPath.row==2)
                {
                    webView.address = @"http://guidedcalendar.wordpress.com/guided-calendar-known-issues/";
                    webView.pageTitle = @"Known Issues";
                }
                else if (indexPath.row==3)
                {
                    webView.address = @"http://guidedcalendar.wordpress.com/guided-calendar-announcements";
                    webView.pageTitle = @"Announcements";
                    
                }
                [self presentModalViewController:webView animated:YES];
            }
            break;
        }
        default:
            break;
    }
}

-(void)itemSelectedForCustom:(ItemSelectViewController *)itemSelectViewController
{
    CustomeAnglesViewController *angles = [[CustomeAnglesViewController alloc] initWithNibName:@"CustomeAnglesViewController" bundle:nil];
    angles.delegate = itemSelectViewController;
    
    [self.navigationController pushViewController:angles
                                         animated:YES];
    
    [angles release];

    
}

-(void)switchChanged:(ItemSelectViewController *)itemSelectViewController withSwitchValue:(BOOL)switchValue
{
    SavedSettings *_settings = [Shared getSettings];
    //_settings._calculationMethod = _activeSelectedCalcMethod;
    _settings._notAutopickCalcMethod = !switchValue;
    [_settings saveSettings];
    
}

-(void)invokeActionSheetWithMsg:(NSString *)msg withTag:(int)tag
{
    UIActionSheet *actionSheet = [[UIActionSheet alloc] initWithTitle:msg
                                                             delegate:self
                                                    cancelButtonTitle:@"Cancel" 
                                               destructiveButtonTitle:@"Yes"
                                                    otherButtonTitles:nil];
    
    actionSheet.tag=tag;
    actionSheet.actionSheetStyle = UIActionSheetStyleBlackTranslucent;
    [actionSheet showInView:self.navigationController.view];
}

-(void)itemSelected:(ItemSelectViewController *)itemSelectViewController withItemIndexSelected:(int)selectedIndex
{
    _activeSelectedCalcMethod = selectedIndex;
    SavedSettings *_settings = [Shared getSettings];

    
    //NSString *msg = @"Changing the %@ will invalidate existing Prayer Events that are linked to the current %@, are you sure you want to proceed?";
    //@"Existing calculated prayer events linked to the current Calculation Method will not be updated to reflect the new Calculation Method. Are you sure you want to continue?"
    //@"Existing calculated prayer events linked to the current Asr Calculation Method will not be updated to reflect the new Asr Calculation Method. Are you sure you want to continue?" 
    if (itemSelectViewController.tag == TAG_CALCMETHOD)
    {
        BOOL bCustomWasChanged = _settings._customIshaAngle!=_activeCustomIsha || _settings._customFajrAngle!=_activeCustomFajr;
        
        if (selectedIndex!=_settings._calculationMethod || bCustomWasChanged)
        {
            [self invokeActionSheetWithMsg:[NSString stringWithFormat:ACTIONSHEET_MSG, @"Calculation Method", @"Calculation Method"] withTag:itemSelectViewController.tag];
            
            /*UIActionSheet *actionSheet = [[UIActionSheet alloc] initWithTitle:[NSString stringWithFormat:msg, @"Calculation Method", @"Calculation Method"]
                                                                     delegate:self
                                                            cancelButtonTitle:@"Cancel" 
                                                       destructiveButtonTitle:nil
                                                            otherButtonTitles:@"Yes" , nil];
            
            actionSheet.tag=itemSelectViewController.tag;
            [actionSheet showInView:self.navigationController.view];*/
            
            
        }
    }
    else if (itemSelectViewController.tag == TAG_MATHHAB)
    {
        if (selectedIndex+1!=_settings._mathhab)
        {
            [self invokeActionSheetWithMsg:[NSString stringWithFormat:ACTIONSHEET_MSG, @"Asr Calculation Method", @"Asr Calculation Method"] withTag:itemSelectViewController.tag];
            /*UIActionSheet *actionSheet = [[UIActionSheet alloc] initWithTitle:[NSString stringWithFormat:msg, @"Asr Calculation Method", @"Asr Calculation Method"]
                                                                     delegate:self
                                                            cancelButtonTitle:@"Cancel" 
                                                       destructiveButtonTitle:nil
                                                            otherButtonTitles:@"Yes" , nil];
            
            //actionSheet.tag=TAG_ACTIONSHEET_EVENT_REPEATABLE;
            actionSheet.tag=itemSelectViewController.tag;
            [actionSheet showInView:self.navigationController.view];*/
        }
        
    }
    else if (itemSelectViewController.tag == TAG_LANGUAGE_SEL)
    {
        SavedSettings *settings = [Shared getSettings];
        
        settings._prayerNamesDisplayOptions = selectedIndex+1;
        [settings saveSettings];
        
        self.bNeedToRefresh = true;//_initialLanguageSelection!=selectedIndex+1;
    }
    else if (itemSelectViewController.tag == TAG_DLS)
    {
        SavedSettings *settings = [Shared getSettings];
        if (settings.dlsState!=selectedIndex)
        {
            _activeSelectedDLS = selectedIndex;
            [self invokeActionSheetWithMsg:[NSString stringWithFormat:ACTIONSHEET_MSG, @"Daylight Savings setting", @"Daylight Savings setting"] withTag:itemSelectViewController.tag];
            
            //settings.dlsState = selectedIndex;
            //[settings saveSettings];
        }
    }
    
    NSIndexPath *indexPath = [NSIndexPath indexPathForRow:2 inSection:1];
    
    
    [self.settingsTable beginUpdates];
    [self.settingsTable reloadRowsAtIndexPaths:[[NSArray alloc] initWithObjects:indexPath, nil] withRowAnimation:UITableViewRowAnimationNone];
    [self.settingsTable endUpdates];
    
    indexPath = [NSIndexPath indexPathForRow:4 inSection:1];
    
    
    [self.settingsTable beginUpdates];
    [self.settingsTable reloadRowsAtIndexPaths:[[NSArray alloc] initWithObjects:indexPath, nil] withRowAnimation:UITableViewRowAnimationNone];
    [self.settingsTable endUpdates];
}


-(void)itemSelectionCancelled:(ItemSelectViewController *)itemSelectViewController
{
    
}

- (void)actionSheet:(UIActionSheet *)actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex
{
    NSLog(@"Button Index = %i", buttonIndex);
    if (buttonIndex==0)
    {
        SavedSettings *_settings = [Shared getSettings];
        if (actionSheet.tag == TAG_CALCMETHOD)
        {
            _settings._calculationMethod = _activeSelectedCalcMethod;
        }
        else if (actionSheet.tag == TAG_MATHHAB)
        {
            _settings._mathhab = _activeSelectedCalcMethod+1;
        }
        else if (actionSheet.tag == TAG_UPDATE_LOC)
        {
            [self.navigationController popViewControllerAnimated:YES];
            [self.delegate getCurrentLocation:self];
            // no idea
        }
        else if (actionSheet.tag == TAG_DLS)
        {
            _settings.dlsState = _activeSelectedDLS;
            //[_settings saveSettings];
            //[self.settingsTable reloadData];
            //self.bNeedToRefresh = YES;
        }
        //_settings._notAutopickCalcMethod = YES;
        if (actionSheet.tag!=TAG_UPDATE_LOC)
        {
            [_settings saveSettings];
            [self.settingsTable reloadData];
            self.bNeedToRefresh = YES;
        }
    }
    
}


@end
