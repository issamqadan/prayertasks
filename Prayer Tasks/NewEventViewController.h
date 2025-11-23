//
//  NewEventViewController.h
//  Guided Cal
//
//  Created by Issam Qadan on 2/20/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@protocol EventCreateDelegate;

@interface NewEventViewController : UIViewController
{
    UIButton *btnCreateEvent;
    UIButton *btnCreatePrayerRelatedEvent;
    
    id<EventCreateDelegate> delegate;
}


@property (retain, nonatomic) IBOutlet UIButton *btnCreateEvent;
@property (retain, nonatomic) IBOutlet UIButton *btnCreatePrayerRelatedEvent;

@property (assign, nonatomic) id<EventCreateDelegate> delegate;

-(IBAction)createEvent:(id)sender;
-(IBAction)createPrayerEvent:(id)sender;

@end

@protocol EventCreateDelegate
-(void)newEventCreated:(NewEventViewController *)controller;
-(void)newEventPrayerCreated:(NewEventViewController *)controller;
@end