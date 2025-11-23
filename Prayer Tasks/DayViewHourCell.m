//
//  DayViewHourCell.m
//  Prayer Tasks
//
//  Created by Issam S Qadan on 9/29/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "DayViewHourCell.h"

@implementation DayViewHourCell

@synthesize hourLabel;//, startPrayerBtn, EndPrayerBtn;

- (id)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier
{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        // Initialization code
    }
    return self;
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated
{
    [super setSelected:selected animated:animated];
    
    // Configure the view for the selected state
}
@end
