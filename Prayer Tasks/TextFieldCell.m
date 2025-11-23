//
//  TextFieldCell.m
//  Guided Cal
//
//  Created by Issam Qadan on 1/15/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import "TextFieldCell.h"

@implementation TextFieldCell

@synthesize TextField;

- (id)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier
{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) 
    {
        
        // Initialization code
    }
    return self;
}

-(IBAction)resize:(id)sender
{
    self.TextField.frame = CGRectMake(10, 5, 275, 33.0);
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated
{
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

@end
