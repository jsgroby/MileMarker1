//
//  LogEntry.h
//  MileMarker1
//
//  Created by Jeffrey S. Groby on 1/15/10.
//  Copyright 2010 The Develüpe Group LLC. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <sqlite3.h>

@interface LogEntry : NSObject {

	NSInteger logID;
	NSString *logDate;
	NSString *logDesc;
	NSString *odoBeg;
	NSString *odoEnd;
	NSString *businessMiles;
	NSString *personalMiles;
	
	//Intrnal variables to keep track of the state of the object.
	BOOL isDirty;
	BOOL isDetailViewHydrated;
}

@property (nonatomic, readonly) NSInteger logID;
@property (nonatomic, copy) NSString *logDate;
@property (nonatomic, copy) NSString *logDesc;
@property (nonatomic, copy) NSString *odoBeg;
@property (nonatomic, copy) NSString *odoEnd;
@property (nonatomic, copy) NSString *businessMiles;
@property (nonatomic, copy) NSString *personalMiles;

@property (nonatomic, readwrite) BOOL isDirty;
@property (nonatomic, readwrite) BOOL isDetailViewHydrated;

//Static methods.
+ (void) getInitialDataToDisplay:(NSString *)dbPath;
+ (void) finalizeStatements;

//Instance methods.
- (id) initWithPrimaryKey:(NSInteger)pk;
- (void) deleteLogEntry;
- (void) addLogEntry;
- (void) hydrateDetailViewData;
- (void) saveAllData;

@end
