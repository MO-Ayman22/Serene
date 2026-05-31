//
//  UIFont+Serene.m
//  Serene
//
//  Created by Mohamed Ayman on 23/05/2026.
//

#import "UIFont+Serene.h"

@implementation UIFont (Serene)

#pragma mark - Large Title

+ (UIFont *)srn_largeTitle {
    return [UIFont systemFontOfSize:34
                             weight:UIFontWeightBold];
}

#pragma mark - Title

+ (UIFont *)srn_title1 {
    return [UIFont systemFontOfSize:28
                             weight:UIFontWeightBold];
}

+ (UIFont *)srn_title2 {
    return [UIFont systemFontOfSize:22
                             weight:UIFontWeightBold];
}

+ (UIFont *)srn_title3 {
    return [UIFont systemFontOfSize:20
                             weight:UIFontWeightSemibold];
}

#pragma mark - Headline

+ (UIFont *)srn_headline {
    return [UIFont systemFontOfSize:17
                             weight:UIFontWeightSemibold];
}

+ (UIFont *)srn_headlineMedium {
    return [UIFont systemFontOfSize:17
                             weight:UIFontWeightMedium];
}

#pragma mark - Body

+ (UIFont *)srn_body {
    return [UIFont systemFontOfSize:17
                             weight:UIFontWeightRegular];
}

+ (UIFont *)srn_bodyMedium {
    return [UIFont systemFontOfSize:17
                             weight:UIFontWeightMedium];
}

+ (UIFont *)srn_bodySemibold {
    return [UIFont systemFontOfSize:17
                             weight:UIFontWeightSemibold];
}

#pragma mark - Callout

+ (UIFont *)srn_callout {
    return [UIFont systemFontOfSize:16
                             weight:UIFontWeightRegular];
}

+ (UIFont *)srn_calloutMedium {
    return [UIFont systemFontOfSize:16
                             weight:UIFontWeightMedium];
}

#pragma mark - Subheadline

+ (UIFont *)srn_subheadline {
    return [UIFont systemFontOfSize:15
                             weight:UIFontWeightRegular];
}

+ (UIFont *)srn_subheadlineSemibold {
    return [UIFont systemFontOfSize:15
                             weight:UIFontWeightSemibold];
}

#pragma mark - Footnote

+ (UIFont *)srn_footnote {
    return [UIFont systemFontOfSize:13
                             weight:UIFontWeightRegular];
}

+ (UIFont *)srn_footnoteSemibold {
    return [UIFont systemFontOfSize:13
                             weight:UIFontWeightSemibold];
}

#pragma mark - Caption

+ (UIFont *)srn_caption1 {
    return [UIFont systemFontOfSize:12
                             weight:UIFontWeightRegular];
}

+ (UIFont *)srn_caption2 {
    return [UIFont systemFontOfSize:11
                             weight:UIFontWeightRegular];
}

@end
