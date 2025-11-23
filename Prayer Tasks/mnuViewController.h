//
//  mnuViewController.h
//  Guided Cal
//
//  Created by Issam Qadan on 12/3/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@protocol menuItemSelectionDelegate;

@interface mnuViewController : UIViewController<UITableViewDelegate, UITableViewDataSource>
{
    UITableView *choicesTableView;
    NSMutableArray *choices;
    NSMutableArray *choicesIcon;
    UIImageView *bgv;
    
    int selection;
    
@private
    id<menuItemSelectionDelegate> delegate;
}


@property (retain, nonatomic) IBOutlet UITableView *choicesTableView;
@property (retain, nonatomic) IBOutlet UIImageView *bgv;
@property (retain, nonatomic) NSMutableArray *choices;
@property (retain, nonatomic) NSMutableArray *choicesIcon;
@property (assign) int selection;
@property (nonatomic, assign) id<menuItemSelectionDelegate> delegate;

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil withChoices:(NSMutableArray *)inChoices;
+(void)invokeAMenu:(NSMutableArray *)menuItems :(NSMutableArray *)menuIcons:(UIView *)containorView:(id)target;

@end

@protocol menuItemSelectionDelegate
-(void)itemSelected:(mnuViewController *)itemSelectViewController withItemIndexSelected:(int)selectedIndex;
@end
