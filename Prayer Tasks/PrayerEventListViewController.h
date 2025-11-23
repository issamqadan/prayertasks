//
//  PrayerEventListViewController.h
//  Guided Cal
//
//  Created by Issam Qadan on 5/29/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@protocol PrayerEventEditDelegate;

@interface PrayerEventListViewController : UIViewController<UITableViewDelegate, UITableViewDataSource>


@property (retain, nonatomic) IBOutlet UITableView *theTableView;
@property (retain, nonatomic) IBOutlet UISegmentedControl *prayerEventTypes;
@property (retain, nonatomic) IBOutlet UINavigationBar *topBar;
@property (retain, nonatomic) IBOutlet UIToolbar *bottomBar;
@property (retain, nonatomic) IBOutlet UIBarButtonItem *btnDone;

@property (retain, nonatomic) EKEvent *eventToEdit;

@property (retain, nonatomic) NSMutableArray *_prayerEventList;
@property (retain, nonatomic) NSArray *_filterList;

@property (nonatomic, assign) id<PrayerEventEditDelegate> delegate;

-(id)initWithPrayerEventList:(NSMutableArray *)prayerEventList;


-(IBAction)tapDone:(id)sender;
-(IBAction)createNew:(id)sender;
-(NSArray *)getPrayerEventsForPrayerIndex:(int)prayerIndex;
-(IBAction)filterByPrayerIndex:(id)sender;

@end

@protocol PrayerEventEditDelegate
-(void)prayerEventListViewController:(PrayerEventListViewController *)controller withPrayerEvent:(EKEvent *)event;
-(void)prayerEventListViewController:(PrayerEventListViewController *)controller createNewPrayerEvent:(BOOL)create;
@end