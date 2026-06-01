#import "OnboardingPageViewController.h"

@interface OnboardingPageViewController ()

@property (nonatomic, weak) IBOutlet UIImageView *pageIcon;
@property (nonatomic, weak) IBOutlet UILabel *titleLabel;
@property (nonatomic, weak) IBOutlet UILabel *subtitleLabel;

@end

@implementation OnboardingPageViewController

- (instancetype)initWithPage:(OnboardingPage *)page {
    self = [super init];
    if (self) {
        _page = page;
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self updateUIWithData];
}

- (void)updateUIWithData {
    if (self.page) {
        self.pageIcon.image = [UIImage imageNamed: self.page.imageName];
        self.titleLabel.text = self.page.title;
        self.subtitleLabel.text = self.page.subtitle;
    }
}

- (void)setPage:(OnboardingPage *)page {
    _page = page;
    if (self.isViewLoaded) {
        [self updateUIWithData];
    }
}

@end
