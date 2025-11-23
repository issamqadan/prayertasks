//
//  DayViewHourCell.h
//  Prayer Tasks
//
//  Created by Issam S Qadan on 9/29/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <UIKit/UIKit.h>

@protocol navigatePrayerDelegate;

@interface DayViewHourCell : UITableViewCell
{
    UILabel *hourLabel;
    id<navigatePrayerDelegate> delegate;
    
    //UIButton *startPrayerBtn;
    //UIButton *EndPrayerBtn;
}

@property (retain, nonatomic) IBOutlet UILabel *hourLabel;
//@property (retain, nonatomic) IBOutlet UIButton *startPrayerBtn;
//@property (retain, nonatomic) IBOutlet UIButton *EndPrayerBtn;

@end

@protocol navigatePrayerDelegate

@end
