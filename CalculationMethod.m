//
//  CalculationMethod.m
//  Prayer Tasks
//
//  Created by Issam S Qadan on 9/19/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "CalculationMethod.h"
#import "CountryCodes.h"

static NSMutableArray *ccByCountries;

@implementation CalculationMethod
@synthesize fajrAngle, ishaAngle, name, methodIndex, m_fixedMaghribDuration;

- (id)init
{
    self = [super init];
    if (self) 
    {
        // Initialization code here.
    }
    
    return self;
}

- (id)initWithName:(NSString *)xname andWithFajrAngle:(double)fa andWithIshaAngle:(double)ia withMethodIndex:(int)mi
{
    self = [super init];
    if (self) 
    {
        // Initialization code here.
        self.fajrAngle = fa;
        self.ishaAngle = ia;
        self.name = xname;
        self.methodIndex=mi;
    }
    
    return self;
}

- (id)initWithName:(NSString *)xname andWithFajrAngle:(double)fa andWithFixedMaghribDuration:(int)md withMethodIndex:(int)mi
{
    self = [super init];
    if (self)
    {
        // Initialization code here.
        self.fajrAngle = fa;
        self.ishaAngle = 0.0;
        self.m_fixedMaghribDuration = md;
        self.name = xname;
        self.methodIndex=mi;
    }
    
    return self;
}

+(id)searchInArrayWithPred:(NSMutableArray *)anArray:(NSString *)predicateFormat
{
	NSPredicate *_anyPred = [NSPredicate predicateWithFormat:predicateFormat];
	NSArray *_retArray = [anArray filteredArrayUsingPredicate:_anyPred];
	
	if ([_retArray count]>0)
		return [_retArray objectAtIndex:0];
	
	return nil;
}

+(int)getCalMethodIndexWithCountryCode:(NSString *)ccode
{
    if (ccByCountries==nil || [ccByCountries count]==0)
        ccByCountries = [CountryCodes getCountryCodes];
    
	CountryCodes *cc= [CalculationMethod searchInArrayWithPred:ccByCountries:[NSString stringWithFormat:@"code == '%@'", [ccode lowercaseString]]];
    return  cc.index;
}

+(NSArray *)getCalculationMethodNames
{
    NSString *str = @"Karachi:(Fajr Angle 18°, Isha Angle 18°);ISNA:(Fajr Angle 15°, Isha Angle 15°);Muslim World League:(Fajr Angle 18°, Isha Angle 17°);Umm Al-Qura:(Fajr Angle 19°, Isha Angle 19°);Egyption General Authority:(Fajr Angle 20°, Isha Angle 18°);Fixed:(Fajr Angle 19.5°, Isha Angle 19.5°);Umm Al-Qura - FIXED:(Fajr Angle 19°, Isha Angle NA)";
    
    SavedSettings *_settings = [Shared getSettings];
    NSString *fullMethodNameStr = [NSString stringWithFormat:@"%@;%@", str, [CalculationMethod getCustomCalculationLine]];//[NSString stringWithFormat:@"Custom:(Fajr Angle %.1f°, Isha Angle %.1f°)", _settings._customFajrAngle, _settings._customIshaAngle]];
    return [fullMethodNameStr componentsSeparatedByString:@";"];
}

+(NSString *)getCustomCalculationLine
{
    SavedSettings *_settings = [Shared getSettings];
    NSString *customStr= [NSString stringWithFormat:@"Custom:(Fajr Angle %.1f°, Isha Angle %.1f°)", _settings._customFajrAngle, _settings._customIshaAngle];
    
    return customStr;
}

+(NSMutableArray *)getCalculationMethods
{    
    NSMutableArray *CalculationMethods = [[NSMutableArray alloc]init];
    [CalculationMethods addObject:[[CalculationMethod alloc] initWithName:@"Karachi" andWithFajrAngle:18.0 andWithIshaAngle:18.0 withMethodIndex:0]];
    [CalculationMethods addObject:[[CalculationMethod alloc] initWithName:@"ISNA" andWithFajrAngle:15.0 andWithIshaAngle:15.0 withMethodIndex:1]];
    [CalculationMethods addObject:[[CalculationMethod alloc] initWithName:@"MuslimWorldLegue" andWithFajrAngle:18.0 andWithIshaAngle:17.0 withMethodIndex:2]];
    [CalculationMethods addObject:[[CalculationMethod alloc] initWithName:@"UmmAlQura" andWithFajrAngle:19.0 andWithIshaAngle:19.0 withMethodIndex:3]];
    [CalculationMethods addObject:[[CalculationMethod alloc] initWithName:@"Egypt" andWithFajrAngle:20.0 andWithIshaAngle:18.0 withMethodIndex:4]];
    [CalculationMethods addObject:[[CalculationMethod alloc] initWithName:@"Fixed" andWithFajrAngle:19.5 andWithIshaAngle:19.5 withMethodIndex:5]];
    [CalculationMethods addObject:[[CalculationMethod alloc] initWithName:@"UmmAlQura- Fixed" andWithFajrAngle:19.0 andWithFixedMaghribDuration:90 withMethodIndex:6]];
    
     SavedSettings *_settings = [Shared getSettings];
    
    [CalculationMethods addObject:[[CalculationMethod alloc] initWithName:@"Custom" andWithFajrAngle:_settings._customFajrAngle andWithIshaAngle:_settings._customIshaAngle withMethodIndex:6]];
    
    return CalculationMethods;
}
+(NSString *) isEquals:(double)fajr :(double)isha
{
    NSMutableArray *methods = [CalculationMethod getCalculationMethods];
    NSString *_name=@"";
    for (CalculationMethod *method in methods)
    {
        if (isha == method.ishaAngle && fajr == method.fajrAngle)
        {
            _name = method.name;
            break;
        }
    }
    return _name;
}

+ (CAGradientLayer *) getGradient:(CGRect) rec:(NSArray *)colors:(float) layerOpacity:(float)LayerCornerRadius
{
	CAGradientLayer *gradient = [CAGradientLayer layer];
	gradient.frame = rec;
	gradient.colors = colors;
	gradient.opacity = layerOpacity;
	gradient.cornerRadius = LayerCornerRadius;
	
	
	return gradient;
}


+ (CALayer *) getGradient:(CGRect) rec:(NSArray *)colors
{
	CAGradientLayer *gradient = [CAGradientLayer layer];
	gradient.frame = rec;
	gradient.colors = colors;
	
	return (CALayer *)gradient;
}

+ (UIView *) getGradienView: (CGRect) rect
{
	return ([self getGradienView:rect : nil]);
}

+ (UIView *)getGradienView:(CGRect) rect: (NSArray *) colors
{
	UIView *view = [[[UIView alloc] initWithFrame:rect] autorelease];
	CAGradientLayer *gradient = [CAGradientLayer layer];
	gradient.frame = view.bounds;
	
	if (nil!=colors)
	{
		gradient.colors=colors;
	}
	else 
	{
		gradient.colors = [NSArray arrayWithObjects:(id)[[UIColor darkGrayColor] CGColor],
						   (id)[[UIColor blackColor] CGColor], 
						   nil];
	}
	
	[view.layer insertSublayer:gradient atIndex:0];
	
	return view;
	
}

@end
