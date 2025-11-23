//
//  SettingUpViewController.h
//  Prayer Tasks
//
//  Created by Issam S Qadan on 10/5/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "HelpAboutViewController.h"
#import "ItemSelectViewController.h"

@protocol settingsDelegate; 

@interface SettingUpViewController : UIViewController<UITableViewDelegate, UITableViewDataSource, ItemSelectionDelegate, UIActionSheetDelegate>
{
    UITableView *settingsTable;
    int _activeSelectedCalcMethod;
    float _activeCustomFajr;
    float _activeCustomIsha;
    
    int _initialLanguageSelection;
    int _activeSelectedDLS;

@private
    id<settingsDelegate> delegate;
}

@property (retain, nonatomic) IBOutlet UITableView *settingsTable;
@property (assign, nonatomic) id<settingsDelegate> delegate;

@property (assign) BOOL bNeedToRefresh;

@end

@protocol settingsDelegate
-(void)applySettings:(SettingUpViewController *)settings;
-(void)getCurrentLocation:(SettingUpViewController *)settings;
-(void)deleteUnwatedEvents:(SettingUpViewController *)settings;
-(void)showCurrentLocation:(SettingUpViewController *)settings;
@end
