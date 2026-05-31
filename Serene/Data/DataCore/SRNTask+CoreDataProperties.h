//
//  SRNTask+CoreDataProperties.h
//  Serene
//
//  Created by Mohamed Ayman on 26/05/2026.
//
//

#import "SRNTask+CoreDataClass.h"


NS_ASSUME_NONNULL_BEGIN

@interface SRNTask (CoreDataProperties)

+ (NSFetchRequest<SRNTask *> *)fetchRequest NS_SWIFT_NAME(fetchRequest());

@property (nullable, nonatomic, copy) NSString *category;
@property (nullable, nonatomic, copy) NSDate *createdAt;
@property (nullable, nonatomic, copy) NSDate *date;
@property (nullable, nonatomic, copy) NSString *desc;
@property (nonatomic) BOOL hasReminder;
@property (nonatomic) BOOL isCompleted;
@property (nonatomic) BOOL isPinned;
@property (nonatomic) int32_t order;
@property (nullable, nonatomic, copy) NSString *priority;
@property (nullable, nonatomic, copy) NSString *recurring;
@property (nullable, nonatomic, copy) NSUUID *taskID;
@property (nullable, nonatomic, copy) NSString *time;
@property (nullable, nonatomic, copy) NSString *title;

@end

NS_ASSUME_NONNULL_END
