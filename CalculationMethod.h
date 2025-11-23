//
//  CalculationMethod.h
//  Prayer Tasks
//
//  Created by Issam S Qadan on 9/19/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface CalculationMethod : NSObject
{
    double fajrAngle;
    double ishaAngle;
    NSString *name;
    
    int methodIndex;
    
    int m_fixedMaghribDuration;
}

@property (assign) int m_fixedMaghribDuration;

@property (assign) double fajrAngle;
@property (assign) double ishaAngle;
@property (assign) int methodIndex;

@property (retain, nonatomic) NSString *name;

//- (id)initWithName:(NSString *)name andWithFajrAngle:(double)fa andWithIshaAngle:(double)ia;
- (id)initWithName:(NSString *)xname andWithFajrAngle:(double)fa andWithIshaAngle:(double)ia withMethodIndex:(int)mi;
- (id)initWithName:(NSString *)xname andWithFajrAngle:(double)fa andWithFixedMaghribDuration:(int)md withMethodIndex:(int)mi;
+(NSMutableArray *)getCalculationMethods;
+(id)searchInArrayWithPred:(NSMutableArray *)anArray:(NSString *)predicateFormat;
+(int)getCalMethodIndexWithCountryCode:(NSString *)ccode;

+ (CAGradientLayer *) getGradient:(CGRect) rec:(NSArray *)colors;
+ (UIView *)getGradienView:(CGRect) rect: (NSArray *) colors;
+ (UIView *) getGradienView: (CGRect) rect;
+ (CAGradientLayer *) getGradient:(CGRect) rec:(NSArray *)colors:(float) layerOpacity:(float)LayerCornerRadius;
+(NSArray *)getCalculationMethodNames;
+(NSString *)getCustomCalculationLine;

+(NSString *) isEquals:(double)fajr :(double)isha;

@end
