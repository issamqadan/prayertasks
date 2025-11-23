//
//  ListOfCalendarsViewController.h
//  Prayer Tasks
//
//  Created by Issam Qadan on 11/13/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>
//#import <EventKit/EventKit.h>
//#import <EventKitUI/EventKitUI.h>
#import "DFetch.h"

@protocol CaledendarSelectedDelegate; 

@interface ListOfCalendarsViewController : UIViewController<UITableViewDelegate, UITableViewDataSource>
{
    Dfetch *_cals;
    UINavigationItem *navItem;
    UINavigationBar *navBar;
    EKEventStore *curEventStore; 
    
    NSMutableArray *cals;                   // System calendars
    NSMutableArray *selCals;                // selected calendar (subset of system calenders)
    NSMutableArray *yesNoCals;
    
    UITableView *calListTableView;
    
    id<CaledendarSelectedDelegate> delegate;
}

-(id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil andWithEventStore:(EKEventStore *)evenStore;

@property (retain, nonatomic ) IBOutlet UINavigationBar *navBar;
@property (retain, nonatomic ) IBOutlet UINavigationItem *navItem;

@property (retain, nonatomic ) NSMutableArray *selCals;
@property (retain, nonatomic ) EKEventStore *curEventStore;  
@property (retain, nonatomic ) NSMutableArray *cals;
@property (retain, nonatomic ) NSMutableArray *yesNoCals;
@property (retain, nonatomic ) IBOutlet UITableView *calListTableView;

@property (nonatomic, assign) id<CaledendarSelectedDelegate> delegate;
@property (retain, nonatomic) NSString *strSelectedCalendars;
@property (retain, nonatomic) NSString *strSavedSelectedCalendars;
@property (assign) BOOL bCalendarListIsDirty;

-(void)setCurCalsState;
-(IBAction)pressDone:(id)sender;
-(IBAction)pressCancel:(id)sender;
-(void)saveSelectedCalendars;

@end

@protocol CaledendarSelectedDelegate
-(void)calendarItemSelected:(ListOfCalendarsViewController *)controller;
-(void)calendarSelectionDidNotChange:(ListOfCalendarsViewController *)controller;

@end