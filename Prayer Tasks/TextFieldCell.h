//
//  TextFieldCell.h
//  Guided Cal
//
//  Created by Issam Qadan on 1/15/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface TextFieldCell : UITableViewCell
{
    UITextField *TextField;
}

@property (retain, nonatomic) IBOutlet UITextField *TextField;
-(IBAction)resize:(id)sender;
@end
