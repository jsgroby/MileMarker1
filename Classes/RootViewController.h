//
//  RootViewController.h
//  MileMarker1
//
//  Created by Jeffrey S. Groby on 1/15/10.
//  Copyright 2010 The Develüpe Group LLC. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <MessageUI/MessageUI.h>
#import <MessageUI/MFMailComposeViewController.h>

@class LogEntry, AddViewController, DetailViewController;

@interface RootViewController : UITableViewController <MFMailComposeViewControllerDelegate>{
	
	MileMarkerAppDelegate *appDelegate;
	AddViewController *avController;
	DetailViewController *dvController;
	UINavigationController *addNavigationController;
	UIToolbar *toolbar;
}

- (IBAction)infoButtonPressed:(id)sender;
- (void)displayComposerSheet;

@end
