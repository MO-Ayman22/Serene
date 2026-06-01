//
//  OnboardingViewModel.m
//  Serene
//
//  Created by Mohamed Ayman on 31/05/2026.
//

#import "OnboardingViewModel.h"

@implementation OnboardingPage

+ (instancetype)pageWithImage:(NSString *)imageName
                        title:(NSString *)title
                     subtitle:(NSString *)subtitle {

    OnboardingPage *page = [[OnboardingPage alloc] init];
    page.imageName = imageName;
    page.title = title;
    page.subtitle = subtitle;
    return page;
}

@end

@implementation OnboardingViewModel

- (instancetype)init {
    self = [super init];
    if (self) {
        _currentIndex = 0;
        _pages = [self buildPages];
    }
    return self;
}

- (NSArray<OnboardingPage *> *)buildPages {

    return @[
        [OnboardingPage pageWithImage:@"onboarding_1"
                                title:@"Welcome to Serene"
                             subtitle:@"Organize your life peacefully.\nStay focused every day."],

        [OnboardingPage pageWithImage:@"onboarding_2"
                                title:@"Smart Organization"
                             subtitle:@"Priorities, categories, and\nfilters that work for you."],

        [OnboardingPage pageWithImage:@"onboarding_3"
                                title:@"Gentle Reminders"
                             subtitle:@"Never miss a task with\nquiet, timely notifications."],

        [OnboardingPage pageWithImage:@"onboarding_4"
                                title:@"Day & Night"
                             subtitle:@"Light and dark modes designed\nfor eye comfort, always."]
    ];
}

- (NSInteger)totalPages {
    return self.pages.count;
}

- (BOOL)isLastPage {
    return self.currentIndex == self.pages.count - 1;
}

- (OnboardingPage *)currentPage {
    return self.pages[self.currentIndex];
}

- (void)previousPage {
    
    if (self.currentIndex > 0) {
        self.currentIndex--;
    }
}

- (void)nextPage {

    if (![self isLastPage]) {
        self.currentIndex++;
    }
}

- (OnboardingPage *)pageAtIndex:(NSInteger)index {

    if (index < 0 || index >= self.pages.count) {
        return nil;
    }

    return self.pages[index];
}

@end
