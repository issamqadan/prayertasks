//
//  CustomeAnglesViewController.h
//  Guided Cal
//
//  Created by Issam Qadan on 5/21/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@protocol updateCustomeValueDelgate;

@interface CustomeAnglesViewController : UIViewController

@property (retain, nonatomic) IBOutlet UIView *m_container;

@property (retain, nonatomic) IBOutlet UIButton *m_btnSave;

@property (retain, nonatomic) IBOutlet UILabel *m_lblFajr;
@property (retain, nonatomic) IBOutlet UILabel *m_lblIsha;

@property (retain, nonatomic) IBOutlet UIStepper *m_stprFajr;
@property (retain, nonatomic) IBOutlet UIStepper *m_stprIsha;

@property (retain, nonatomic) IBOutlet UILabel *m_lblLocation;

@property (retain, nonatomic) IBOutlet UILabel *m_lblFajrCaption;
@property (retain, nonatomic) IBOutlet UILabel *m_lblIshaCaption;

@property (retain, nonatomic) IBOutlet UILabel *m_lblCurrentMethodName;
@property (nonatomic, assign) id<updateCustomeValueDelgate> delegate;

-(IBAction)stepFajrAngle:(id)sender;
-(IBAction)stepIshaAngle:(id)sender;
-(IBAction)save:(id)sender;

-(void)stepAngle:(id)sender;


@end

@protocol updateCustomeValueDelgate
-(void)updateCustomValues:(CustomeAnglesViewController *)controller;
@end
