//
//  SceneDelegate.m
//  Serene
//
//  Created by Mohamed Ayman on 26/05/2026.
//

#import "SceneDelegate.h"
#import "MainTabBarController.h"
#import "OnboardingViewController.h"
#import "OnboardingPageViewController.h"
#import "SRNConstants.h"

@implementation SceneDelegate

- (void)scene:(UIScene *)scene
    willConnectToSession:(UISceneSession *)session
                 options:(UISceneConnectionOptions *)connectionOptions {

    self.window = [[UIWindow alloc]
                   initWithWindowScene:(UIWindowScene *)scene];
    self.window.tintColor = [UIColor systemBlueColor];

    BOOL onboardingDone = [[NSUserDefaults standardUserDefaults]
                           boolForKey:kOnboardingDone];

    if (!onboardingDone) {
        [self showOnboarding];
    } else {
        [self showMainApp];
    }

    [self.window makeKeyAndVisible];
}

#pragma mark - Navigation

- (void)showOnboarding {

    UIStoryboard *sb = [UIStoryboard storyboardWithName:@"Onboarding" bundle:nil];

    OnboardingViewController *vc =
    [sb instantiateViewControllerWithIdentifier:@"OnboardingViewController"];

    __weak typeof(self) weakSelf = self;

    vc.onOnboardingComplete = ^{
        [[NSUserDefaults standardUserDefaults] setBool:YES forKey:kOnboardingDone];
        [weakSelf showMainApp];
    };

    self.window.rootViewController = vc;
}

- (void)showMainApp {
    MainTabBarController *tabBar =
        [[MainTabBarController alloc] init];
    self.window.rootViewController = tabBar;
}

#pragma mark - Lifecycle

- (void)sceneDidBecomeActive:(UIScene *)scene {
    //
}

- (void)sceneDidEnterBackground:(UIScene *)scene {
    //
}

@end
