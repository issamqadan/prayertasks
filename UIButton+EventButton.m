//
//  UIButton+EventButton.m
//  Guided Cal
//
//  Created by Issam Qadan on 2/14/12.
//  Copyright (c) 2012 IQMobSoft, LLC. All rights reserved.
//

static int TAG_BUTTON_BGVIEW=100000010;
static int TAG_BUTTON_TITLE=100000011;
static int TAG_BUTTON_DESCRIPTION=10000012;
static int TAG_IMGVIEW_ICON=10000013;

#import "UIButton+EventButton.h"

@implementation UIButton (EventButton)

 - (void)setupButton:(NSString *)eventTitle description:(NSString *) description 
{
    UIView *bgcolorview = [[UIView alloc]initWithFrame:CGRectMake(0, 0, self.frame.size.width, self.frame.size.height)];
    bgcolorview.layer.cornerRadius = 5.0f;
    //bgcolorview.backgroundColor = [[UIColor alloc] initWithRed:0.60 green:0.65 blue:0.65 alpha:0.35];
    bgcolorview.backgroundColor = [UIColor colorWithPatternImage:[UIImage imageNamed:@"EventBG.png"]];
    //bgcolorview.alpha =0.25;
    bgcolorview.tag = TAG_BUTTON_BGVIEW;
    [bgcolorview setUserInteractionEnabled:NO];
    [self addSubview:bgcolorview];
    //[bgcolorview bringSubviewToFront:self];
    [bgcolorview release];
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.font = [UIFont fontWithName:@"Helvetica-Bold" size:14.0f];
    
    CGSize titleLabelSize = CGSizeMake(self.frame.size.width-5, self.frame.size.height-([description length]==0?0:25));
    CGSize titleSize = [eventTitle sizeWithFont:titleLabel.font constrainedToSize:titleLabelSize lineBreakMode:titleLabel.lineBreakMode];
    titleLabel.frame = CGRectMake(5, 5, titleSize.width, titleSize.height);
    
    //[self setBackgroundColor:[UIColor whiteColor]];
   // UILabel *titleLabel = [[UILabel alloc] initWithFrame:CGRectMake(5, 0, self.frame.size.width-10, (self.frame.size.height/2)<=25?25:self.frame.size.height/2)];
    
    if (self.frame.size.height>=75)
    {
        titleLabel.numberOfLines = (int)((self.frame.size.height -25)/25);
    }
    titleLabel.tag = TAG_BUTTON_TITLE;
    
    titleLabel.textColor = [self titleColorForState:UIControlStateNormal];
    //titleLabel.shadowColor = [UIColor blackColor];
    titleLabel.backgroundColor = [UIColor clearColor];
    titleLabel.text = eventTitle;
    [self addSubview:titleLabel];
    [self bringSubviewToFront:titleLabel];
    [titleLabel release];
                         
    if ([description length]>0 && self.frame.size.height>=50)
    {
       /* UILabel *descriptionLabel = [[UILabel alloc] initWithFrame:CGRectMake(5, (self.frame.size.height/2)<=25?25:self.frame.size.height/2, self.frame.size.width-10, (self.frame.size.height/2)<=25?25:self.frame.size.height/2)];*/
        /*if (self.frame.size.height>=100)
        {
            descriptionLabel.numberOfLines = 2;
        }*/
        
        UILabel *descriptionLabel = [[UILabel alloc] init];
        
      /*   UILabel *descriptionLabel = [[UILabel alloc] initWithFrame:CGRectMake(5,titleSize.height, self.frame.size.width-10, (self.frame.size.height/2)<=25?25:self.frame.size.height/2)];
       */
        descriptionLabel.font = [UIFont fontWithName:@"Helvetica" size:12.0f];
        
        CGSize descLabelSize = CGSizeMake(self.frame.size.width-5, self.frame.size.height - titleSize.height);
        
        CGSize descSize = [description sizeWithFont:descriptionLabel.font constrainedToSize:descLabelSize lineBreakMode:descriptionLabel.lineBreakMode];
        descriptionLabel.frame = CGRectMake(5, titleSize.height + 5,descSize.width, descSize.height);

        
        
        descriptionLabel.tag = TAG_BUTTON_DESCRIPTION;
        
        descriptionLabel.textColor = [self titleColorForState:UIControlStateNormal];
        descriptionLabel.backgroundColor = [UIColor clearColor];
        descriptionLabel.text = description;
        [self addSubview:descriptionLabel];
        [self bringSubviewToFront:descriptionLabel];
        [descriptionLabel release];
    }
    //[self addDropShadow];
    //[self setBackgroundImage:[UIImage imageNamed:@"eventBtn.png"] forState:UIControlStateNormal];
}

-(void)updateEventStatus:(EKEvent *)curEvent
{
    if (curEvent.availability == EKEventAvailabilityTentative)
    {
        self.backgroundColor = [[UIColor alloc] initWithRed:0.9 green:0.9 blue:0.9 alpha:1.0];
        self.layer.borderColor = [[UIColor grayColor]CGColor];
        [self setTitleColor: [UIColor grayColor] forState:UIControlStateNormal];
        
        ((UILabel *)[self viewWithTag:TAG_BUTTON_TITLE]).textColor = [UIColor grayColor];
        ((UILabel *)[self viewWithTag:TAG_BUTTON_DESCRIPTION]).textColor = [UIColor grayColor];
        
        self.alpha =0.75f;
        
        CAShapeLayer *shapeLayer = [CAShapeLayer layer];
        CGRect shapeRect = self.frame;
        [shapeLayer setBounds:shapeRect];
        [shapeLayer setPosition:CGPointMake(shapeRect.origin.x, shapeRect.origin.y)];
        [shapeLayer setFillColor:[[UIColor clearColor] CGColor]];
        [shapeLayer setStrokeColor:[[UIColor blackColor] CGColor]];
        [shapeLayer setLineWidth:1.0f];
        [shapeLayer setLineJoin:kCALineJoinRound];
        [shapeLayer setLineDashPattern:
         [NSArray arrayWithObjects:[NSNumber numberWithInt:10], 
          [NSNumber numberWithInt:5], 
          nil]];
        UIBezierPath *path = [UIBezierPath bezierPathWithRoundedRect:shapeRect cornerRadius:self.layer.cornerRadius];
        [shapeLayer setPath:path.CGPath];
        [[self layer] addSublayer:shapeLayer];
    }
        
    
}

- (void)makePrayerIcon:(int)prayerIndex
{
    UIImage *_iconImg = [UIImage imageNamed:[NSString stringWithFormat:@"icon_0%i.png", prayerIndex]];
    UIImageView *_iconImgView = [[UIImageView alloc] initWithImage:_iconImg];
    _iconImgView.tag = TAG_IMGVIEW_ICON;
    _iconImgView.alpha = 0.75f;
    //_iconImgView.backgroundColor = [self.backgroundColor colorWithAlphaComponent:0.75];
    //_iconImgView.alpha = 0.50f;
    _iconImgView.frame = CGRectMake(self.frame.size.width-27.5, self.frame.size.height-27.5, 25, 25);
    //_iconImgView.layer.cornerRadius = 5.0f;
    [self addSubview:_iconImgView];
    [_iconImgView release];
    [self sendSubviewToBack:_iconImgView];
}

/*
 - (void)setUILabelTextWithVerticalAlignTop:(NSString *)theText {
 // labelSize is hard-wired but could use constants to populate the size
 CGSize labelSize = CGSizeMake(250, 50);
 CGSize theStringSize = [theText sizeWithFont:myUILabel.font constrainedToSize:labelSize lineBreakMode:myUILabel.lineBreakMode];
 myUILabel.frame = CGRectMake(myUILabel.frame.origin.x, myUILabel.frame.origin.y, theStringSize.width, theStringSize.height);
 myUILabel.text = theText;
 }
 */

- (void)addDropShadow
{
    //self.layer.cornerRadius = 8.0f;
    self.layer.masksToBounds = NO;
    //self.layer.borderWidth = 1.0f;
    
    self.layer.shadowColor = [UIColor blackColor].CGColor;
    self.layer.shadowOpacity = 0.75;
    self.layer.shadowRadius = 1.5f;
    self.layer.shadowOffset = CGSizeMake(1.0f, 1.0f);
}

- (void)autoSize
{
    UIView *bgcolorview = [self viewWithTag:TAG_BUTTON_BGVIEW];
    bgcolorview.frame = CGRectMake(0, 0, self.frame.size.width, self.frame.size.height);
    UILabel *lblTitle = (UILabel *)[self viewWithTag:TAG_BUTTON_TITLE];
    lblTitle.frame = CGRectMake(lblTitle.frame.origin.x, lblTitle.frame.origin.y, self.frame.size.width-10, lblTitle.frame.size.height);
    UILabel *lblDescription = (UILabel *)[self viewWithTag:TAG_BUTTON_DESCRIPTION];
    lblDescription.frame = CGRectMake(lblDescription.frame.origin.x, lblDescription.frame.origin.y, self.frame.size.width-10, lblDescription.frame.size.height);
    UIImageView *imgv = (UIImageView *)[self viewWithTag:TAG_IMGVIEW_ICON];
    imgv.frame = CGRectMake(self.frame.size.width-27.5, self.frame.size.height-27.5, imgv.frame.size.width, imgv.frame.size.height);
}

- (void)setButtonBackgroundColor:(UIColor *)bgColor
{
    UIView *bgcolorview = [self viewWithTag:TAG_BUTTON_BGVIEW];
    bgcolorview.backgroundColor = bgColor;
}

- (void)setEventButtonTitle:(NSString *)eventTitle
{
    UILabel *lbl = (UILabel *)[self viewWithTag:TAG_BUTTON_TITLE];
    lbl.text = eventTitle;
}
- (void)setEventButtonDescription:(NSString *)eventDescription
{
    UILabel *lbl = (UILabel *)[self viewWithTag:TAG_BUTTON_DESCRIPTION];
    lbl.text = eventDescription;
}
- (NSString *)getEventButtonTitle
{
    UILabel *lbl = (UILabel *)[self viewWithTag:TAG_BUTTON_TITLE];
    return  lbl.text;
}
- (NSString *)getEventButtonDescription
{
    UILabel *lbl = (UILabel *)[self viewWithTag:TAG_BUTTON_DESCRIPTION];
    return lbl.text;
}

@end
