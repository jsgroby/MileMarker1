//
//  MileMarkerAppDelegate.h
//  MileMarker1
//
//  Created by Jeffrey S. Groby on 1/15/10.
//  Copyright 2010 The Develüpe Group LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@class LogEntry;

@interface MileMarkerAppDelegate : NSObject <UIApplicationDelegate> {
    
    UIWindow *window;
    UINavigationController *navigationController;
	
	//To hold a list of logentry objects
	NSMutableArray *logentryArray;
}

@property (nonatomic, retain) IBOutlet UIWindow *window;
@property (nonatomic, retain) IBOutlet UINavigationController *navigationController;

@property (nonatomic, retain) NSMutableArray *logentryArray;

- (void) copyDatabaseIfNeeded;
- (void) copyPlistIfNeeded;
- (void) readPlist;
- (void) writeToPlist;
- (NSString *) getDBPath;
- (NSString *) getPlistPath;

- (void) removeLogEntry:(LogEntry *)logentryObj;
- (void) addLogEntry:(LogEntry *)logentryObj;

@end

