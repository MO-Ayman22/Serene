//
//  NSDate+Serene.h
//  Serene
//
//  Created by Mohamed Ayman on 24/05/2026.
//

#import <Foundation/Foundation.h>

@interface NSDate (Serene)

#pragma mark - Checks
- (BOOL)srn_isToday;
- (BOOL)srn_isTomorrow;
- (BOOL)srn_isYesterday;
- (BOOL)srn_isPast;
- (BOOL)srn_isFuture;
- (BOOL)srn_isSameDay:(NSDate *)date;

#pragma mark - Formatting
- (NSString *)srn_timeString;
- (NSString *)srn_dateString;
- (NSString *)srn_fullDateString;
- (NSString *)srn_relativeDateString;
- (NSString *)srn_dayOfWeekString;
- (NSString *)srn_monthYearString;
- (NSString *)srn_shortDateString;

#pragma mark - Manipulation
- (NSDate *)srn_startOfDay;
- (NSDate *)srn_endOfDay;
- (NSDate *)srn_tomorrow;
- (NSDate *)srn_yesterday;
- (NSDate *)srn_dateByAddingDays:(NSInteger)days;

#pragma mark - Components
- (NSInteger)srn_day;
- (NSInteger)srn_month;
- (NSInteger)srn_year;
- (NSInteger)srn_hour;
- (NSInteger)srn_minute;
- (NSInteger)srn_weekday;

#pragma mark - Factory
+ (NSDate *)srn_today;
+ (NSDate *)srn_dateFromString:(NSString *)string;
+ (NSString *)srn_stringFromDate:(NSDate *)date;

@end
