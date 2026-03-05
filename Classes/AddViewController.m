//
//  AddViewController.m
//  MileMarker1
//
//  Created by Jeffrey S. Groby on 1/15/10.
//  Copyright 2010 The Develüpe Group LLC. All rights reserved.
//

#import "AddViewController.h"
#import "LogEntry.h"

@implementation AddViewController

@synthesize scrollView;

/*
// Override initWithNibName:bundle: to load the view using a nib file then perform additional customization that is not appropriate for viewDidLoad.
- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil {
    if (self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil]) {
        // Custom initialization
    }
    return self;
}
*/

/*
// Implement loadView to create a view hierarchy programmatically.
- (void)loadView {
}
*/


// Implement viewDidLoad to do additional setup after loading the view.
- (void)viewDidLoad {
    [super viewDidLoad];
	
	self.title = @"Add LogEntry";
 
	self.navigationItem.leftBarButtonItem = [[[UIBarButtonItem alloc] 
											  initWithBarButtonSystemItem:UIBarButtonSystemItemCancel 
											   target:self action:@selector(cancel_Clicked:)] autorelease];
	
	self.navigationItem.rightBarButtonItem = [[[UIBarButtonItem alloc] 
											   initWithBarButtonSystemItem:UIBarButtonSystemItemSave 
											   target:self action:@selector(save_Clicked:)] autorelease];
	
	self.view.backgroundColor = [UIColor groupTableViewBackgroundColor];
	
	[[NSNotificationCenter defaultCenter] addObserver: self 
											 selector: @selector(keyboardWasShown:)
												 name: UIKeyboardDidShowNotification 
											   object: nil];
	
    [[NSNotificationCenter defaultCenter] addObserver: self
											 selector: @selector(keyboardWasHidden:)
												 name: UIKeyboardDidHideNotification 
											   object: nil];
	
	keyboardShown = NO; // 1
	[scrollView setContentSize: CGSizeMake( 320, 480)]; // 2
 }


- (void) viewWillAppear:(BOOL)animated {
	[super viewWillAppear:animated];
	
	NSDate *today = [NSDate date];
	NSDateFormatter *dateFormat = [[NSDateFormatter alloc] init];
	[dateFormat setDateFormat:@"MM-dd-yyyy"];
	NSString *dateString = [dateFormat stringFromDate:today];
	NSLog(@"date: %@", dateString);
	
	//Set the textboxes to empty string.
	//txtLogDate.text = @"";
	txtLogDate.text = dateString;
	txtLogDesc.text = @"";
	txtOdoBeg.text = @"";
	txtOdoEnd.text = @"";
	txtBusinessMiles.text = @"";
	txtPersonalMiles.text = @"";
	
	//Make the LogDate textfield to be the first responder.
	[txtLogDate becomeFirstResponder];
}

- (BOOL) textFieldShouldReturn: (UITextField*) theTextField {
    return [theTextField resignFirstResponder];
}

- (void)keyboardWasShown:(NSNotification*)aNotification {
    if (keyboardShown) return;
	
    NSDictionary* info = [aNotification userInfo];
	
    // Get the size of the keyboard.
    NSValue* aValue = [info objectForKey:UIKeyboardBoundsUserInfoKey];
    CGSize keyboardSize = [aValue CGRectValue].size;
	
    // Resize the scroll view (which is the root view of the window)
    CGRect viewFrame = [scrollView frame];
    viewFrame.size.height -= keyboardSize.height;
    scrollView.frame = viewFrame;
	
    // Scroll the active text field into view.
    CGRect textFieldRect = [activeField frame];
    [scrollView scrollRectToVisible:textFieldRect animated:YES];
	
    keyboardShown = YES;
}

- (void)keyboardWasHidden:(NSNotification*)aNotification {
    NSDictionary* info = [aNotification userInfo];
	
    // Get the size of the keyboard.
    NSValue* aValue = [info objectForKey:UIKeyboardBoundsUserInfoKey];
    CGSize keyboardSize = [aValue CGRectValue].size;
	
    // Reset the height of the scroll view to its original value
    CGRect viewFrame = [scrollView frame];
    viewFrame.size.height += keyboardSize.height;
    [scrollView scrollRectToVisible:CGRectMake(0, 0, 1, 1) animated:YES];
    scrollView.frame = viewFrame;
	
    keyboardShown = NO;
}

- (void)textFieldDidBeginEditing:(UITextField *)textField {
    activeField = textField;
}

- (void)textFieldDidEndEditing:(UITextField *)textField {
    activeField = nil;
}


- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
    // Return YES for supported orientations
    return (interfaceOrientation == UIInterfaceOrientationPortrait);
}


- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning]; // Releases the view if it doesn't have a superview
    // Release anything that's not essential, such as cached data
}

- (void) save_Clicked:(id)sender {
	
	MileMarkerAppDelegate *appDelegate = (MileMarkerAppDelegate *)[[UIApplication sharedApplication] delegate];
	
	//Create a LogEntry Object.
	LogEntry *logentryObj = [[LogEntry alloc] initWithPrimaryKey:0];
	
	NSString *temptxtLogDate = txtLogDate.text;
	temptxtLogDate = [temptxtLogDate stringByReplacingOccurrencesOfString:@"," withString:@" "];
	[txtLogDate setText:temptxtLogDate];
	logentryObj.logDate = txtLogDate.text;
	
	NSString *temptxtLogDesc = txtLogDesc.text;
	temptxtLogDesc = [temptxtLogDesc stringByReplacingOccurrencesOfString:@"," withString:@";"];
	[txtLogDesc setText:temptxtLogDesc];
	logentryObj.logDesc = txtLogDesc.text;
	
	NSString *temptxtOdoBeg = txtOdoBeg.text;
	temptxtOdoBeg = [temptxtOdoBeg stringByReplacingOccurrencesOfString:@"," withString:@""];
	[txtOdoBeg setText:temptxtOdoBeg];
	logentryObj.odoBeg = txtOdoBeg.text;
	
	NSString *temptxtOdoEnd = txtOdoEnd.text;
	temptxtOdoEnd = [temptxtOdoEnd stringByReplacingOccurrencesOfString:@"," withString:@""];
	[txtOdoEnd setText:temptxtOdoEnd];
	logentryObj.odoEnd = txtOdoEnd.text;
	
	NSString *temptxtBusinessMiles = txtBusinessMiles.text;
	temptxtBusinessMiles = [temptxtBusinessMiles stringByReplacingOccurrencesOfString:@"," withString:@""];
	[txtBusinessMiles setText:temptxtBusinessMiles];
	logentryObj.businessMiles = txtBusinessMiles.text;
	
	NSString *temptxtPersonalMiles = txtPersonalMiles.text;
	temptxtPersonalMiles = [temptxtPersonalMiles stringByReplacingOccurrencesOfString:@"," withString:@""];
	[txtPersonalMiles setText:temptxtPersonalMiles];
	logentryObj.personalMiles = txtPersonalMiles.text;

	logentryObj.isDirty = NO;
	logentryObj.isDetailViewHydrated = YES;
	
	//Add the object
	[appDelegate addLogEntry:logentryObj];
	
	//Dismiss the controller.
	[self.navigationController dismissModalViewControllerAnimated:YES];
}

- (void) cancel_Clicked:(id)sender {
	
	//Dismiss the controller.
	[self.navigationController dismissModalViewControllerAnimated:YES];
}

- (void)dealloc {
    [super dealloc];
}


@end
