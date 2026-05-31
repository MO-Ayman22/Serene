//
//  NSDate+Serene.m
//  Serene
//
//  Created by Mohamed Ayman on 24/05/2026.
//

#import "NSDate+Serene.h"

@implementation NSDate (Serene)

#pragma mark - Checks

- (BOOL)srn_isToday {
    return [[NSCalendar currentCalendar] isDateInToday:self];
}

- (BOOL)srn_isTomorrow {
    return [[NSCalendar currentCalendar] isDateInTomorrow:self];
}

- (BOOL)srn_isYesterday {
    return [[NSCalendar currentCalendar] isDateInYesterday:self];
}

- (BOOL)srn_isPast {
    return [self compare:[NSDate date]] == NSOrderedAscending;
}

- (BOOL)srn_isFuture {
    return [self compare:[NSDate date]] == NSOrderedDescending;
}

- (BOOL)srn_isSameDay:(NSDate *)date {
    return [[NSCalendar currentCalendar] isDate:self
                                    inSameDayAsDate:date];
}

#pragma mark - Formatting

- (NSString *)srn_timeString {
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    formatter.dateFormat = @"h:mm a";
    return [formatter stringFromDate:self];
}

- (NSString *)srn_dateString {
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    formatter.dateFormat = @"MMM d, yyyy";
    return [formatter stringFromDate:self];
}

- (NSString *)srn_fullDateString {
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    formatter.dateFormat = @"EEEE, MMMM d";
    return [formatter stringFromDate:self];
}

- (NSString *)srn_relativeDateString {
    if ([self srn_isToday])     return @"Today";
    if ([self srn_isTomorrow])  return @"Tomorrow";
    if ([self srn_isYesterday]) return @"Yesterday";
    return [self srn_dateString];
}

- (NSString *)srn_dayOfWeekString {
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    formatter.dateFormat = @"EEE";
    return [formatter stringFromDate:self];
}

- (NSString *)srn_monthYearString {
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    formatter.dateFormat = @"MMMM yyyy";
    return [formatter stringFromDate:self];
}

- (NSString *)srn_shortDateString {
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    formatter.dateFormat = @"MMM d";
    return [formatter stringFromDate:self];
}

#pragma mark - Manipulation

- (NSDate *)srn_startOfDay {
    return [[NSCalendar currentCalendar] startOfDayForDate:self];
}

- (NSDate *)srn_endOfDay {
    NSDateComponents *components = [[NSDateComponents alloc] init];
    components.day = 1;
    components.second = -1;
    return [[NSCalendar currentCalendar] dateByAddingComponents:components
                                                         toDate:[self srn_startOfDay]
                                                        options:0];
}

- (NSDate *)srn_tomorrow {
    return [self srn_dateByAddingDays:1];
}

- (NSDate *)srn_yesterday {
    return [self srn_dateByAddingDays:-1];
}

- (NSDate *)srn_dateByAddingDays:(NSInteger)days {
    NSDateComponents *components = [[NSDateComponents alloc] init];
    components.day = days;
    return [[NSCalendar currentCalendar] dateByAddingComponents:components
                                                         toDate:self
                                                        options:0];
}

#pragma mark - Components

- (NSInteger)srn_day {
    return [[NSCalendar currentCalendar] component:NSCalendarUnitDay
                                          fromDate:self];
}

- (NSInteger)srn_month {
    return [[NSCalendar currentCalendar] component:NSCalendarUnitMonth
                                          fromDate:self];
}

- (NSInteger)srn_year {
    return [[NSCalendar currentCalendar] component:NSCalendarUnitYear
                                          fromDate:self];
}

- (NSInteger)srn_hour {
    return [[NSCalendar currentCalendar] component:NSCalendarUnitHour
                                          fromDate:self];
}

- (NSInteger)srn_minute {
    return [[NSCalendar currentCalendar] component:NSCalendarUnitMinute
                                          fromDate:self];
}

- (NSInteger)srn_weekday {
    return [[NSCalendar currentCalendar] component:NSCalendarUnitWeekday
                                          fromDate:self];
}

#pragma mark - Factory

+ (NSDate *)srn_today {
    return [NSDate date];
}

+ (NSDate *)srn_dateFromString:(NSString *)string {
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    formatter.dateFormat = @"yyyy-MM-dd";
    return [formatter dateFromString:string];
}

+ (NSString *)srn_stringFromDate:(NSDate *)date {
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    formatter.dateFormat = @"yyyy-MM-dd";
    return [formatter stringFromDate:date];
}

@end
