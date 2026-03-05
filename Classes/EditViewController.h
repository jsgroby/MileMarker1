//
//  EditViewController.h
//  MileMarker1
//
//  Created by Jeffrey S. Groby on 1/15/10.
//  Copyright 2010 The Develüpe Group LLC. All rights reserved.
//

#import <UIKit/UIKit.h>


@interface EditViewController : UIViewController {
	
	IBOutlet UITextField *txtField;
	NSString *keyOfTheFieldToEdit;
	NSString *nameOfTheFieldToEdit;
	NSString *editValue;
	id objectToEdit;
}

@property (nonatomic, retain) id objectToEdit;
@property (nonatomic, retain) NSString *keyOfTheFieldToEdit;
@property (nonatomic, retain) NSString *nameOfTheFieldToEdit;
@property (nonatomic, retain) NSString *editValue;

- (IBAction) save_Clicked:(id)sender;
- (IBAction) cancel_Clicked:(id)sender;

@end
