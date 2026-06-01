//
//  OnboardingViewModel.h
//  Serene
//
//  Created by Mohamed Ayman on 31/05/2026.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface OnboardingPage : NSObject

@property (nonatomic, strong) NSString *imageName;
@property (nonatomic, strong) NSString *title;
@property (nonatomic, strong) NSString *subtitle;

+ (instancetype)pageWithImage:(NSString *)imageName
                        title:(NSString *)title
                     subtitle:(NSString *)subtitle;

@end

@interface OnboardingViewModel : NSObject

@property (nonatomic, assign) NSInteger currentIndex;
@property (nonatomic, strong) NSArray<OnboardingPage *> *pages;

- (NSInteger)totalPages;
- (BOOL)isLastPage;

- (void)nextPage;
- (void)previousPage;

- (OnboardingPage *)currentPage;
- (OnboardingPage *)pageAtIndex:(NSInteger)index;

@end
NS_ASSUME_NONNULL_END
