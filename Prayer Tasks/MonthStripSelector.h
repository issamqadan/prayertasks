//
//  MonthStripSelector.h
//  Guided Cal
//
//  Created by Issam Qadan on 11/25/11.
//  Copyright (c) 2011 IQMobSoft, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@protocol DateScrollerPickedDelegate;

@interface MonthStripSelector : UIViewController<UIScrollViewDelegate>
{
    UIScrollView *dateScroller;
    UIButton *pickedDate;
    
    NSArray *_monthNames;
    NSMutableArray *monthList;
    NSMutableArray *dateList;
    
    NSDate *curDate;
    
    int _iCurrentSelectedMonth;
    UIButton *_lastBtnPicked;
    UIColor *_pickedMonthColor;
    UIColor *_pickedMonthBorderColor;
    
@private
    id<DateScrollerPickedDelegate> delegate;
}

@property (retain, nonatomic) UIColor *_notPickedMonthColor;
@property (retain, nonatomic) UIColor *_pickedMonthColor;
@property (retain, nonatomic) NSArray *_monthNames;
@property (retain, nonatomic) IBOutlet UIScrollView *dateScroller;
@property (retain, nonatomic) UIButton *pickedDate;

@property (retain, nonatomic) NSMutableArray *monthList;
@property (retain, nonatomic) NSMutableArray *dateList;

@property (retain, nonatomic) NSDate *curDate;

@property (nonatomic, assign)  id<DateScrollerPickedDelegate> delegate;

- (id)initWithCurDate:(NSDate *)inDate;
-(void)initializeDateStrip;
-(void)scrollToCurrentMonth;
-(void)scrollToCurrentMonth:(BOOL)animate;

-(void)navigateToDate:(NSDate *)inDate;

-(id)getLineView;

-(void)pickADate:(id)sender;

-(void)navigateMonth:(int)dir;


-(void)_logScrollPosition:(id)sender;

@end

@protocol DateScrollerPickedDelegate
-(void)pickADateFromStrip:(NSDate *)pickedDate;
@end