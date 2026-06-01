//
//  OnboardingViewController.m
//  Serene
//
//  Created by Mohamed Ayman on 31/05/2026.
//

#import "OnboardingViewController.h"
#import "OnboardingViewModel.h"
#import "OnboardingPageViewController.h"
#import "SRNConstants.h"

@interface OnboardingViewController ()
<UIPageViewControllerDataSource, UIPageViewControllerDelegate>

@property (nonatomic, strong) OnboardingViewModel *viewModel;
@property (nonatomic, strong) UIPageViewController *pageViewController;

@property (nonatomic, weak) IBOutlet UIPageControl *pageControl;
@property (nonatomic, weak) IBOutlet UIButton *continueButton;
@property (nonatomic, weak) IBOutlet UIButton *skipButton;

@end

@implementation OnboardingViewController

#pragma mark - Lifecycle

- (void)viewDidLoad {
    [super viewDidLoad];

    self.viewModel = [[OnboardingViewModel alloc] init];

    self.pageControl.numberOfPages = self.viewModel.totalPages;
    self.pageControl.currentPage = 0;
    self.pageControl.pageIndicatorTintColor = [UIColor systemGray4Color];
    self.pageControl.currentPageIndicatorTintColor = [UIColor systemBlueColor];
    
    [self updateUI];
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];

    if (self.pageViewController.viewControllers.count > 0) {
        return;
    }

    OnboardingPageViewController *firstVC =
    [self pageControllerAtIndex:0];

    [self.pageViewController setViewControllers:@[firstVC]
                                      direction:UIPageViewControllerNavigationDirectionForward
                                       animated:NO
                                     completion:nil];
}

#pragma mark - Segue

- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {

    if (![segue.destinationViewController isKindOfClass:UIPageViewController.class]) {
        return;
    }

    self.pageViewController = (UIPageViewController *)segue.destinationViewController;
    self.pageViewController.dataSource = self;
    self.pageViewController.delegate = self;
}

#pragma mark - UI Actions

- (IBAction)continueTapped {

    if (self.viewModel.isLastPage) {
        [self completeOnboarding];
        return;
    }

    [self.viewModel nextPage];

    [self goToPage:self.viewModel.currentIndex];
    [self updateUI];
}

- (IBAction)skipTapped {
    [self completeOnboarding];
}

- (void)completeOnboarding {
    if (self.onOnboardingComplete) {
        self.onOnboardingComplete();
    }
}

#pragma mark - Page Navigation Helper

- (void)goToPage:(NSInteger)index {

    OnboardingPageViewController *vc =
    [self pageControllerAtIndex:index];

    [self.pageViewController setViewControllers:@[vc]
                                      direction:UIPageViewControllerNavigationDirectionForward
                                       animated:YES
                                     completion:nil];

    self.pageControl.currentPage = index;
}

- (OnboardingPageViewController *)pageControllerAtIndex:(NSInteger)index {

    OnboardingPage *page = [self.viewModel pageAtIndex:index];
    if (!page) return nil;

    OnboardingPageViewController *vc =
    [self.storyboard instantiateViewControllerWithIdentifier:@"OnboardingPageViewController"];

    vc.page = page;

    return vc;
}

#pragma mark - Update UI

- (void)updateUI {

    BOOL isLast = self.viewModel.isLastPage;

    NSString *title = isLast ? @"Get Started" : @"Continue";
    [self.continueButton setTitle:title forState:UIControlStateNormal];

    self.skipButton.hidden = isLast;
}

#pragma mark - UIPageViewController DataSource

- (UIViewController *)pageViewController:(UIPageViewController *)pageViewController
      viewControllerBeforeViewController:(UIViewController *)viewController {

    OnboardingPageViewController *vc =
    (OnboardingPageViewController *)viewController;

    NSInteger index =
    [self.viewModel.pages indexOfObject:vc.page];

    return [self pageControllerAtIndex:index - 1];
}

- (UIViewController *)pageViewController:(UIPageViewController *)pageViewController
       viewControllerAfterViewController:(UIViewController *)viewController {

    OnboardingPageViewController *vc =
    (OnboardingPageViewController *)viewController;

    NSInteger index =
    [self.viewModel.pages indexOfObject:vc.page];

    return [self pageControllerAtIndex:index + 1];
}

#pragma mark - UIPageViewController Delegate

- (void)pageViewController:(UIPageViewController *)pageViewController
       didFinishAnimating:(BOOL)finished
  previousViewControllers:(NSArray *)previousViewControllers
      transitionCompleted:(BOOL)completed {

    if (!completed) return;

    OnboardingPageViewController *currentVC =
    (OnboardingPageViewController *)pageViewController.viewControllers.firstObject;

    NSInteger index =
    [self.viewModel.pages indexOfObject:currentVC.page];

    self.viewModel.currentIndex = index;
    self.pageControl.currentPage = index;

    [self updateUI];
}

@end
