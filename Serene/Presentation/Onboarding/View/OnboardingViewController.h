//
//  OnboardingViewController.h
//  Serene
//
//  Created by Mohamed Ayman on 31/05/2026.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface OnboardingViewController : UIViewController

@property (nonatomic, copy) void(^onOnboardingComplete)(void);

@end

NS_ASSUME_NONNULL_END
