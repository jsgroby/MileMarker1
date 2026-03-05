//
//  MileMarkerAppDelegate.m
//  MileMarker1
//
//  Created by Jeffrey S. Groby on 1/15/10.
//  Copyright 2010 The Develüpe Group LLC. All rights reserved.
//

#import "MileMarkerAppDelegate.h"
#import "RootViewController.h"
#import "LogEntry.h"

@implementation MileMarkerAppDelegate

@synthesize window;
@synthesize navigationController;
@synthesize logentryArray;


- (void)applicationDidFinishLaunching:(UIApplication *)application {
	
    
	// Sleeps two seconds for splash screen display
	[NSThread sleepForTimeInterval:2];
	
	//Copy database to the user's phone if needed.
	[self copyDatabaseIfNeeded];
	
	//Copy plist file to user's phone if needed.
	[self copyPlistIfNeeded];
	
	//Read the value from the plist file
	[self readPlist];
	
	//Update the value in the plist file
	//[self writeToPlist];
	
	//Initialize the logentry array.
	NSMutableArray *tempArray = [[NSMutableArray alloc] init];
	self.logentryArray = tempArray;
	[tempArray release];
	
	//Once the db is copied, get the initial data to display on the screen.
	[LogEntry getInitialDataToDisplay:[self getDBPath]];
	
	// Configure and show the window
	[window addSubview:[navigationController view]];
	[window makeKeyAndVisible];
}


- (void)applicationWillTerminate:(UIApplication *)application {
	// Save data if appropriate
	
	[self.logentryArray makeObjectsPerformSelector:@selector(saveAllData)];
	
	[LogEntry finalizeStatements];
}

- (void)applicationDidReceiveMemoryWarning:(UIApplication *)application {
    
    //Save all the dirty logentry objects and free memory.
	[self.logentryArray makeObjectsPerformSelector:@selector(saveAllData)];
}

- (void)dealloc {
	[logentryArray release];
	[navigationController release];
	[window release];
	[super dealloc];
}

- (void) copyDatabaseIfNeeded {
	
	//Using NSFileManager we can perform many file system operations.
	NSFileManager *fileManager = [NSFileManager defaultManager];
	NSError *error;
	NSString *dbPath = [self getDBPath];
	BOOL success = [fileManager fileExistsAtPath:dbPath]; 
	
	if(!success) {
		
		NSString *defaultDBPath = [[[NSBundle mainBundle] resourcePath] stringByAppendingPathComponent:@"mmdb.sqlite"];
		success = [fileManager copyItemAtPath:defaultDBPath toPath:dbPath error:&error];
		
		if (!success) 
			NSAssert1(0, @"Failed to create writable database file with message '%@'.", [error localizedDescription]);
	}	
}

- (void) copyPlistIfNeeded {
	
	//Using NSFileManager we can perform many file system operations.
	NSFileManager *fileManager = [NSFileManager defaultManager];
	NSError *error;
	NSString *plistPath = [self getPlistPath];
 	BOOL success = [fileManager fileExistsAtPath:plistPath]; 
	
	if(!success) {
		
		NSString *defaultPlistPath = [[[NSBundle mainBundle] resourcePath] stringByAppendingPathComponent:@"mm1.plist"];
		success = [fileManager copyItemAtPath:defaultPlistPath toPath:plistPath error:&error];
		
		if (!success) 
			NSAssert1(0, @"Failed to create writable plist file with message '%@'.", [error localizedDescription]);
	}	
}

- (void)readPlist
{
    //NSString *filePath = @"/System/Library/CoreServices/SystemVersion.plist";
	NSString *filePath = [self getPlistPath];
	NSMutableDictionary* plistDict = [[NSMutableDictionary alloc] initWithContentsOfFile:filePath];
	
	NSString *value;
	value = [plistDict objectForKey:@"MarketingKey"];
	NSLog(@"The MarketingKey value in mm1.plist is: %@",value);
	if ([value isEqualToString:@"1"]){
		NSLog(@"The value of the key indicates true...");
	}else {
		NSLog(@"The value of the key indicates false...");
		// Begin section to collect user emails for marketing.
		//UIAlertView *alert = [[UIAlertView alloc] initWithTitle:nil message:@"Would you like to stay up to date with new software from Develüpe, makers of MileMarker1?" delegate:self cancelButtonTitle:@"No, don't ask me again." otherButtonTitles:@"Yes", @"Not now.",nil];
		UIAlertView *alert = [[UIAlertView alloc] initWithTitle:nil message:@"Would you like to stay up to date with new software from Develüpe, makers of MileMarker1?" delegate:self cancelButtonTitle:@"Not now." otherButtonTitles:@"Yes", @"No, don't ask me again.",nil];

		[alert show];
		[alert release];
		[plistDict release];
	}

	
	/* You could now call the string "value" from somewhere to return the value of the string in the .plist specified, for the specified key. */
}

- (void)writeToPlist
{
    //NSString *filePath = @"/System/Library/CoreServices/SystemVersion.plist";
	NSString *filePath = [self getPlistPath];
	NSMutableDictionary* plistDict = [[NSMutableDictionary alloc] initWithContentsOfFile:filePath];
	
	[plistDict setValue:@"1" forKey:@"MarketingKey"];
	[plistDict writeToFile:filePath atomically: YES];
	
	/* This would change the firmware version in the plist to 1 by initing the NSDictionary with the plist, then changing the value of the string in the key "MarketingKey" to what you specified */
	[plistDict release];
}

- (NSString *) getDBPath {
	
	//Search for standard documents using NSSearchPathForDirectoriesInDomains
	//First Param = Searching the documents directory
	//Second Param = Searching the Users directory and not the System
	//Expand any tildes and identify home directories.
	NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory , NSUserDomainMask, YES);
	NSString *documentsDir = [paths objectAtIndex:0];
	return [documentsDir stringByAppendingPathComponent:@"mmdb.sqlite"];
}

- (NSString *) getPlistPath {
	
	//Search for standard documents using NSSearchPathForDirectoriesInDomains
	//First Param = Searching the documents directory
	//Second Param = Searching the Users directory and not the System
	//Expand any tildes and identify home directories.
	NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory , NSUserDomainMask, YES);
	NSString *documentsDir = [paths objectAtIndex:0];
	return [documentsDir stringByAppendingPathComponent:@"mm1.plist"];
}

- (void)alertView:(UIAlertView *)alertView clickedButtonAtIndex:(NSInteger)buttonIndex
{
	NSLog(@"You clicked button #%i",buttonIndex);
	if(buttonIndex == 2){
		[self writeToPlist];
		NSLog(@"buttonIndex is two");
	} else if(buttonIndex == 1){
		//Redirect the user to the external subscription site
		[self writeToPlist];
		[[UIApplication sharedApplication] openURL:[NSURL URLWithString: @"http://develupe.com/iPhone/subscribe"]];

		NSLog(@"buttonIndex is one");
	} else {
		NSLog(@"buttonIndex is zero");
	}

	
}

- (void) removeLogEntry:(LogEntry *)logentryObj {
	
	//Delete it from the database.
	[logentryObj deleteLogEntry];
	
	//Remove it from the array.
	[logentryArray removeObject:logentryObj];
}

- (void) addLogEntry:(LogEntry *)logentryObj {
	
	//Add it to the database.
	[logentryObj addLogEntry];
	
	//Add it to the logentry array.
	[logentryArray addObject:logentryObj];
}

@end
