//
//  UIColor+Serene.m
//  Serene
//
//  Created by Mohamed Ayman on 23/05/2026.
//

#import "UIColor+Serene.h"

@implementation UIColor (Serene)

#pragma mark - Background Colors

+ (UIColor *)srn_backgroundPrimary {
    return [UIColor systemGroupedBackgroundColor];
}

+ (UIColor *)srn_backgroundSecondary {
    return [UIColor secondarySystemGroupedBackgroundColor];
}

+ (UIColor *)srn_backgroundTertiary {
    return [UIColor tertiarySystemBackgroundColor];
}

+ (UIColor *)srn_insetGroupBackground {
    return [UIColor secondarySystemGroupedBackgroundColor];
}

#pragma mark - Label Colors

+ (UIColor *)srn_labelPrimary {
    return [UIColor labelColor];
}

+ (UIColor *)srn_labelSecondary {
    return [UIColor secondaryLabelColor];
}

+ (UIColor *)srn_labelTertiary {
    return [UIColor tertiaryLabelColor];
}

+ (UIColor *)srn_labelQuaternary {
    return [UIColor quaternaryLabelColor];
}

#pragma mark - Separator

+ (UIColor *)srn_separator {
    return [UIColor separatorColor];
}

+ (UIColor *)srn_separatorOpaque {
    return [UIColor opaqueSeparatorColor];
}

#pragma mark - Fill Colors

+ (UIColor *)srn_fillPrimary {
    return [UIColor systemFillColor];
}

+ (UIColor *)srn_fillSecondary {
    return [UIColor secondarySystemFillColor];
}

+ (UIColor *)srn_fillTertiary {
    return [UIColor tertiarySystemFillColor];
}

#pragma mark - System Colors

+ (UIColor *)srn_blue {
    return [UIColor systemBlueColor];
}

+ (UIColor *)srn_green {
    return [UIColor systemGreenColor];
}

+ (UIColor *)srn_red {
    return [UIColor systemRedColor];
}

+ (UIColor *)srn_orange {
    return [UIColor systemOrangeColor];
}

+ (UIColor *)srn_yellow {
    return [UIColor systemYellowColor];
}

+ (UIColor *)srn_purple {
    return [UIColor systemPurpleColor];
}

+ (UIColor *)srn_indigo {
    return [UIColor systemIndigoColor];
}

+ (UIColor *)srn_teal {
    return [UIColor systemTealColor];
}

#pragma mark - Priority Colors

+ (UIColor *)srn_priorityLow {
    return [UIColor systemGreenColor];
}

+ (UIColor *)srn_priorityMedium {
    return [UIColor systemOrangeColor];
}

+ (UIColor *)srn_priorityHigh {
    return [UIColor systemRedColor];
}

#pragma mark - Category Colors

+ (UIColor *)srn_categoryWork {
    return [UIColor systemBlueColor];
}

+ (UIColor *)srn_categoryStudy {
    return [UIColor systemIndigoColor];
}

+ (UIColor *)srn_categoryHealth {
    return [UIColor systemGreenColor];
}

+ (UIColor *)srn_categoryPersonal {
    return [UIColor systemOrangeColor];
}

@end
