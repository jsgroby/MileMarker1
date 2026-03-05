//
//  DetailViewController.h
//  MileMarker1
//
//  Created by Jeffrey S. Groby on 1/15/10.
//  Copyright 2010 The Develüpe Group LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@class LogEntry, EditViewController;

@interface DetailViewController : UIViewController <UITableViewDataSource, UITableViewDelegate> {

	IBOutlet UITableView *tableView;
	LogEntry *logentryObj;
	NSIndexPath *selectedIndexPath;
	EditViewController *evController;
}

@property (nonatomic, retain) LogEntry *logentryObj;

@end
