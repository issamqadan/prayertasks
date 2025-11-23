//
//  DatePickerViewController.h
//  Guided Cal
//
//  Created by Issam Qadan on 1/29/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@protocol datePickedDelegate;

@interface DatePickerViewController : UIViewController<UITableViewDelegate, UITableViewDataSource>
{
    NSString *title;
    UITableView *tv;
    NSDate *endDate;
    UIDatePicker *datePicker;
    NSDate *repeatStartDate;
    UINavigationBar *topBar;
    
@private
    id<datePickedDelegate> delegate;
}

@property (retain, nonatomic) NSString *title;

@property (retain, nonatomic) IBOutlet UITableView *tv;
@property (retain, nonatomic) IBOutlet UINavigationBar *topBar;
@property (retain, nonatomic) NSDate *endDate;
@property (retain, nonatomic) NSDate *repeatStartDate;

@property (assign, nonatomic) id<datePickedDelegate> delegate;
@property (retain, nonatomic) IBOutlet UIDatePicker *datePicker;

-(IBAction)pressDone:(id)sender;
-(IBAction)pressCancel:(id)sender;
-(IBAction)updateDate:(id)sender;

@end

@protocol datePickedDelegate
-(void)datePicked:(DatePickerViewController *)controller:(NSDate *)date;
-(void)cancelled:(DatePickerViewController *)controller;
@end
