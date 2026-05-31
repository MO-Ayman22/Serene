//
//  UIFont+Serene.h
//  Serene
//
//  Created by Mohamed Ayman on 23/05/2026.
//

#import <UIKit/UIKit.h>

@interface UIFont (Serene)

#pragma mark - Large Title
+ (UIFont *)srn_largeTitle;

#pragma mark - Title
+ (UIFont *)srn_title1;
+ (UIFont *)srn_title2;
+ (UIFont *)srn_title3;

#pragma mark - Headline
+ (UIFont *)srn_headline;
+ (UIFont *)srn_headlineMedium;

#pragma mark - Body
+ (UIFont *)srn_body;
+ (UIFont *)srn_bodyMedium;
+ (UIFont *)srn_bodySemibold;

#pragma mark - Callout
+ (UIFont *)srn_callout;
+ (UIFont *)srn_calloutMedium;

#pragma mark - Subheadline
+ (UIFont *)srn_subheadline;
+ (UIFont *)srn_subheadlineSemibold;

#pragma mark - Footnote
+ (UIFont *)srn_footnote;
+ (UIFont *)srn_footnoteSemibold;

#pragma mark - Caption
+ (UIFont *)srn_caption1;
+ (UIFont *)srn_caption2;

@end
