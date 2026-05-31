//
//  UIColor+Serene.h
//  Serene
//
//  Created by Mohamed Ayman on 23/05/2026.
//

#import <UIKit/UIKit.h>

@interface UIColor (Serene)

#pragma mark - Background Colors
+ (UIColor *)srn_backgroundPrimary;
+ (UIColor *)srn_backgroundSecondary;
+ (UIColor *)srn_backgroundTertiary;
+ (UIColor *)srn_insetGroupBackground;

#pragma mark - Label Colors
+ (UIColor *)srn_labelPrimary;
+ (UIColor *)srn_labelSecondary;
+ (UIColor *)srn_labelTertiary;
+ (UIColor *)srn_labelQuaternary;

#pragma mark - Separator
+ (UIColor *)srn_separator;
+ (UIColor *)srn_separatorOpaque;

#pragma mark - Fill Colors
+ (UIColor *)srn_fillPrimary;
+ (UIColor *)srn_fillSecondary;
+ (UIColor *)srn_fillTertiary;

#pragma mark - System Colors
+ (UIColor *)srn_blue;
+ (UIColor *)srn_green;
+ (UIColor *)srn_red;
+ (UIColor *)srn_orange;
+ (UIColor *)srn_yellow;
+ (UIColor *)srn_purple;
+ (UIColor *)srn_indigo;
+ (UIColor *)srn_teal;

#pragma mark - Priority Colors
+ (UIColor *)srn_priorityLow;
+ (UIColor *)srn_priorityMedium;
+ (UIColor *)srn_priorityHigh;

#pragma mark - Category Colors
+ (UIColor *)srn_categoryWork;
+ (UIColor *)srn_categoryStudy;
+ (UIColor *)srn_categoryHealth;
+ (UIColor *)srn_categoryPersonal;

@end
