//
//  AddViewController.h
//  MileMarker1
//
//  Created by Jeffrey S. Groby on 1/15/10.
//  Copyright 2010 The Develüpe Group LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@class LogEntry;

@interface AddViewController : UIViewController {

	IBOutlet UITextField *txtLogDate;
	IBOutlet UITextField *txtLogDesc;
	IBOutlet UITextField *txtOdoBeg;
	IBOutlet UITextField *txtOdoEnd;
	IBOutlet UITextField *txtBusinessMiles;
	IBOutlet UITextField *txtPersonalMiles;
	IBOutlet UIScrollView *scrollView;
	UITextField *activeField;
	BOOL keyboardShown;
}

@property (retain,nonatomic) IBOutlet UIScrollView *scrollView;

@end
