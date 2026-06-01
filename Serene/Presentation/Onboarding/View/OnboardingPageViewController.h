//
//  OnboardingPageViewController.h
//  Serene
//
//  Created by Mohamed Ayman on 31/05/2026.
//

#import <UIKit/UIKit.h>
#import "OnboardingViewModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface OnboardingPageViewController : UIViewController

@property (nonatomic, strong) OnboardingPage *page;

- (instancetype)initWithPage:(OnboardingPage *)page;

@end

NS_ASSUME_NONNULL_END
