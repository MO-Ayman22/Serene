//
//  MainTabBarController.m
//  Serene
//
//  Created by Mohamed Ayman on 31/05/2026.
//

#import "MainTabBarController.h"

@implementation MainTabBarController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupAppearance];
}

#pragma mark - Appearance

- (void)setupAppearance {
    UITabBarAppearance *appearance =
        [[UITabBarAppearance alloc] init];
    [appearance configureWithDefaultBackground];

    appearance.backgroundEffect =
        [UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemMaterial];

    self.tabBar.tintColor = [UIColor systemBlueColor];

    self.tabBar.unselectedItemTintColor = [UIColor secondaryLabelColor];

    self.tabBar.standardAppearance = appearance;
    if (@available(iOS 15.0, *)) {
        self.tabBar.scrollEdgeAppearance = appearance;
    }
}

@end
