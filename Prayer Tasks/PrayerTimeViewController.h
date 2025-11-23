//
//  PrayerTimeViewController.h
//  Prayer Tasks
//
//  Created by Issam S Qadan on 9/20/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "MyTime.h"

@interface PrayerTimeViewController : UIViewController<UINavigationControllerDelegate, UITableViewDelegate, UITableViewDataSource, MKReverseGeocoderDelegate, CLLocationManagerDelegate>
{
    UIColor *_activeColor;
    
    UITableView *prayerTable;
    UILabel *lblCity;
    UILabel *lblTodayDate;
    
    CLLocationManager *locationManager;
    NSMutableArray *prayerTimes;
    NSMutableArray *prayerLabel;
    NSMutableArray *prayerLabelA;
    
    NSString *_country;
    
    MyTime *_curprayer;
    
    SavedSettings *activeSavedSettings;
}



@property (nonatomic, retain) NSString *_country;

@property (nonatomic, retain) SavedSettings *activeSavedSettings;

@property (nonatomic, retain) NSMutableArray *prayerLabel;
@property (nonatomic, retain) NSMutableArray *prayerLabelA;
@property (nonatomic, retain) NSMutableArray *prayerTimes;
@property (nonatomic, retain) CLLocationManager *locationManager;

@property (retain, nonatomic) IBOutlet UITableView *prayerTable;
@property (retain, nonatomic) IBOutlet UILabel *lblCity;
@property (retain, nonatomic) IBOutlet UILabel *lblTodayDate;
@property (retain, nonatomic) IBOutlet UIImageView *bg;

+(UITableView *)getPrayerTimesTV:(NSMutableArray *)prayerTimes;
-(void)calcPrayers;

@end
