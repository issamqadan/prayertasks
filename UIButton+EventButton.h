//
//  UIButton+EventButton.h
//  Guided Cal
//
//  Created by Issam Qadan on 2/14/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface UIButton (EventButton)

- (void)setupButton:(NSString *)eventTitle description:(NSString *) description;
- (void)setButtonBackgroundColor:(UIColor *)bgColor;
- (void)autoSize;
- (void)addDropShadow;
- (void)setEventButtonTitle:(NSString *)eventTitle;
- (void)setEventButtonDescription:(NSString *)eventDescription;
- (NSString *)getEventButtonTitle;
- (NSString *)getEventButtonDescription;
- (void)makePrayerIcon:(int)prayerIndex;

-(void)updateEventStatus:(EKEvent *)curEvent;

@end
