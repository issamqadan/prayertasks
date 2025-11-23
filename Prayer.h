//
//  Prayer.h
//  Prayer Tasks
//
//  Created by Issam S Qadan on 9/30/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Location.h"
#import "Calculation.h"

@interface Prayer : NSObject
{
    NSMutableArray *namesEnglish;
    NSMutableArray *namesArabic;
    NSMutableArray *times;
    NSMutableArray *timesDayView;
    Location *location;
    NSDate *curDate;
    int calcMethod;
    BOOL DLS;
    int mathhab;
    
    Calculation *calc;
}

@property (retain, nonatomic) Calculation *calc;

@property (retain, nonatomic) NSMutableArray *namesEnglish;
@property (retain, nonatomic) NSMutableArray *namesArabic;
@property (retain, nonatomic) NSMutableArray *times;
@property (retain, nonatomic) NSMutableArray *timesDayView;
@property (retain, nonatomic) Location *location;
@property (retain, nonatomic) NSDate *curDate;

@property (assign) int calcMethod;
@property (assign) BOOL DLS;
@property (assign) int mathhab;

-(id)initWithLocation: (Location *)mauQu andWithMyDate:(NSDate *)tareekh andWithMathhab:(int) mathhab andWithCalcMethod:(int)cm andWithDLS:(BOOL)dls;

-(void)calculate;

@end
