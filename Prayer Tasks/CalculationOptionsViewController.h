//
//  CalculationOptionsViewController.h
//  Guided Cal
//
//  Created by Issam Qadan on 5/3/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface CalculationOptionsViewController : UIViewController


@property (retain, nonatomic) IBOutlet UITableView *calcOptions;
@property (retain, nonatomic) NSMutableArray *calcOptionsArray;

@end
