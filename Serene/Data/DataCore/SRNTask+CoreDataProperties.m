//
//  SRNTask+CoreDataProperties.m
//  Serene
//
//  Created by Mohamed Ayman on 26/05/2026.
//
//

#import "SRNTask+CoreDataProperties.h"

@implementation SRNTask (CoreDataProperties)

+ (NSFetchRequest<SRNTask *> *)fetchRequest {
	return [NSFetchRequest fetchRequestWithEntityName:@"SRNTask"];
}

@dynamic category;
@dynamic createdAt;
@dynamic date;
@dynamic desc;
@dynamic hasReminder;
@dynamic isCompleted;
@dynamic isPinned;
@dynamic order;
@dynamic priority;
@dynamic recurring;
@dynamic taskID;
@dynamic time;
@dynamic title;

@end
