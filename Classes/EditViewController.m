//
//  EditViewController.m
//  MileMarker1
//
//  Created by Jeffrey S. Groby on 1/15/10.
//  Copyright 2010 The Develüpe Group LLC. All rights reserved.
//

#import "EditViewController.h"


@implementation EditViewController

@synthesize objectToEdit, keyOfTheFieldToEdit, nameOfTheFieldToEdit, editValue;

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
	
	self.view.backgroundColor = [UIColor groupTableViewBackgroundColor];
}

- (void)viewWillAppear:(BOOL)animated {
	
	[super viewWillAppear:YES];
	
	//self.title = [self.keyOfTheFieldToEdit capitalizedString];
	self.title = [self.nameOfTheFieldToEdit capitalizedString];
	//txtField.placeholder = [self.keyOfTheFieldToEdit capitalizedString];
	txtField.placeholder = [self.nameOfTheFieldToEdit capitalizedString];
	txtField.text = self.editValue;
	NSLog(@"%@",[self.keyOfTheFieldToEdit capitalizedString]);
	
	[txtField becomeFirstResponder];
	[txtField setKeyboardType:UIKeyboardTypeASCIICapable];
	if([[self.keyOfTheFieldToEdit capitalizedString] isEqualToString:@"Logdate"] ||
	   [[self.keyOfTheFieldToEdit capitalizedString] isEqualToString:@"Odobeg"] ||
	   [[self.keyOfTheFieldToEdit capitalizedString] isEqualToString:@"Odoend"] || 
	   [[self.keyOfTheFieldToEdit capitalizedString] isEqualToString:@"Businessmiles"] ||
	   [[self.keyOfTheFieldToEdit capitalizedString] isEqualToString:@"Personalmiles"]) {
		[txtField setKeyboardType:UIKeyboardTypeNumbersAndPunctuation];
	}
	
}


- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
    // Return YES for supported orientations
    return (interfaceOrientation == UIInterfaceOrientationPortrait);
}


- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning]; // Releases the view if it doesn't have a superview
    // Release anything that's not essential, such as cached data
}


- (void)dealloc {
	[txtField release];
	[editValue release];
	[keyOfTheFieldToEdit release];
	[nameOfTheFieldToEdit release];
	[objectToEdit release];
    [super dealloc];
}

- (IBAction) save_Clicked:(id)sender {
	
	//Update the value.
	//Invokes the set<Key> method defined in the LogEntry Class.
	NSString *temptxtField = txtField.text;
	temptxtField = [temptxtField stringByReplacingOccurrencesOfString:@"," withString:@";"];
	//[txtLogDesc setText:temptxtLogDesc];
	txtField.text = temptxtField;
	
	[objectToEdit setValue:txtField.text forKey:self.keyOfTheFieldToEdit];
	
	//Pop back to the detail view.
	[self.navigationController popViewControllerAnimated:YES];
}

- (IBAction) cancel_Clicked:(id)sender {
	
	[self.navigationController popViewControllerAnimated:YES];
}


@end
