//
//  menuViewController.h
//  Guided Cal
//
//  Created by Issam Qadan on 12/2/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@protocol menuItemSelectionDelegate;

@interface menuViewController : UIViewController<UITableViewDelegate, UITableViewDataSource>
{
    UITableView *choicesTableView;
    NSMutableArray *choices;
    
    int selection;
    
@private
    id<menuItemSelectionDelegate> delegate;
}


@property (retain, nonatomic) IBOutlet UITableView *choicesTableView;
@property (retain, nonatomic) NSMutableArray *choices;
@property (assign) int selection;
@property (nonatomic, assign) id<menuItemSelectionDelegate> delegate;

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil withChoices:(NSMutableArray *)inChoices;

@end

@protocol menuItemSelectionDelegate
-(void)itemSelected:(menuViewController *)itemSelectViewController withItemIndexSelected:(int)selectedIndex;
@end
