//
//  SRNConstants.h
//  Serene
//
//  Created by Mohamed Ayman on 23/05/2026.
//

#ifndef SRNConstants_h
#define SRNConstants_h

#pragma mark - App
static NSString * const kAppName        = @"Serene";
static NSString * const kAppEmoji       = @"🪷";
static NSString * const kAppTagline     = @"Peaceful productivity";

#pragma mark - UserDefaults Keys
static NSString * const kOnboardingDone = @"onboarding_completed";
static NSString * const kDarkModeKey    = @"dark_mode_enabled";
static NSString * const kStreakKey      = @"current_streak";
static NSString * const kLastStreakDateKey     = @"last_streak_date";

#pragma mark - Notification Identifiers
static NSString * const kTaskReminderID       = @"task_reminder";
static NSString * const kDailySummaryID       = @"daily_summary";
static NSString * const kEveningReminderID    = @"evening_reminder";
static NSString * const kStreakReminderID     = @"streak_reminder";

#pragma mark - Core Data
static NSString * const kTaskEntity          = @"SRNTask";
static NSString * const kDataModelName       = @"SereneDataModel";

#pragma mark - Categories
static NSString * const kCategoryWork        = @"work";
static NSString * const kCategoryStudy       = @"study";
static NSString * const kCategoryHealth      = @"health";
static NSString * const kCategoryPersonal    = @"personal";

#pragma mark - Priority
static NSString * const kPriorityLow         = @"low";
static NSString * const kPriorityMedium      = @"medium";
static NSString * const kPriorityHigh        = @"high";

#pragma mark - Recurring
static NSString * const kRecurringNone        = @"none";
static NSString * const kRecurringDaily       = @"daily";
static NSString * const kRecurringWeekly      = @"weekly";
static NSString * const kRecurringMonthly     = @"monthly";

#pragma mark - Layout
static CGFloat const kCornerRadiusSmall       = 8.0;
static CGFloat const kCornerRadiusMedium      = 10.0;
static CGFloat const kCornerRadiusLarge       = 16.0;
static CGFloat const kDefaultPadding          = 16.0;
static CGFloat const kMinTouchTarget          = 44.0;
static CGFloat const kTabBarHeight            = 83.0;
static CGFloat const kNavBarHeight            = 44.0;
static CGFloat const kTaskCellHeight          = 72.0;

#pragma mark - Animation
static CGFloat const kAnimationFast           = 0.15;
static CGFloat const kAnimationNormal         = 0.25;
static CGFloat const kAnimationSlow           = 0.35;
static CGFloat const kSpringDamping           = 0.7;
static CGFloat const kSpringVelocity          = 0.5;

#pragma mark - Notification Names
static NSString * const kTasksUpdatedNotification   = @"TasksUpdatedNotification";
static NSString * const kThemeChangedNotification   = @"ThemeChangedNotification";
static NSString * const kStreakUpdatedNotification  = @"StreakUpdatedNotification";

#endif /* SRNConstants_h */
