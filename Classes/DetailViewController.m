//
//  DetailViewController.m
//  MileMarker1
//
//  Created by Jeffrey S. Groby on 1/15/10.
//  Copyright 2010 The Develüpe Group LLC. All rights reserved.
//

#import "DetailViewController.h"
#import "LogEntry.h"
#import "EditViewController.h"

@implementation DetailViewController

@synthesize logentryObj;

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

- (void)setEditing:(BOOL)editing animated:(BOOL)animated {
    [super setEditing:editing animated:animated];
    //[self.navigationItem setHidesBackButton:editing animated:animated];
	
    [tableView reloadData];
}


// Implement viewDidLoad to do additional setup after loading the view.
- (void)viewDidLoad {
    [super viewDidLoad];
	
	//self.navigationItem.rightBarButtonItem = self.editButtonItem;
}


- (void) viewWillAppear:(BOOL)animated {
	
	[super viewWillAppear:animated];
	
	self.title = logentryObj.logDesc;
	
	[tableView reloadData];
}

- (void)viewWillDisappear:(BOOL)animated {
	
	[tableView deselectRowAtIndexPath:selectedIndexPath animated:YES];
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
	[evController release];
	[selectedIndexPath release];
	[tableView release];
	[logentryObj release];
    [super dealloc];
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tblView {
    return 6;
}


- (NSInteger)tableView:(UITableView *)tblView numberOfRowsInSection:(NSInteger)section {
    return 1;
}

- (UITableViewCell *)tableView:(UITableView *)tblView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
	static NSString *CellIdentifier = @"Cell";
    
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    if (cell == nil) {
        cell = [[[UITableViewCell alloc] initWithFrame:CGRectZero reuseIdentifier:CellIdentifier] autorelease];
		cell.accessoryType = UITableViewCellAccessoryDetailDisclosureButton;
	}
	
	switch(indexPath.section) {
		case 0:
			cell.textLabel.text = logentryObj.logDate;
			break;
		case 1:
			cell.textLabel.text = logentryObj.logDesc;
			break;
		case 2:
			cell.textLabel.text = logentryObj.odoBeg;
			break;
		case 3:
			cell.textLabel.text = logentryObj.odoEnd;
			break;
		case 4:
			cell.textLabel.text = logentryObj.businessMiles;
			break;
		case 5:
			cell.textLabel.text = logentryObj.personalMiles;
			break;
	}
	
	return cell;
}

- (NSString *)tableView:(UITableView *)tblView titleForHeaderInSection:(NSInteger)section {
	
	NSString *sectionName = nil;
	
	switch (section) {
		case 0:
			sectionName = [NSString stringWithFormat:@"Date"];
			break;
		case 1:
			sectionName = [NSString stringWithFormat:@"Description"];
			break;
		case 2:
			sectionName = [NSString stringWithFormat:@"Begin Odometer"];
			break;
		case 3:
			sectionName = [NSString stringWithFormat:@"End Odometer"];
			break;
		case 4:
			sectionName = [NSString stringWithFormat:@"Business Miles"];
			break;
		case 5:
			sectionName = [NSString stringWithFormat:@"Personal Miles"];
			break;
	}
	
	return sectionName;
}

/*
- (UITableViewCellAccessoryType)tableView:(UITableView *)tv accessoryTypeForRowWithIndexPath:(NSIndexPath *)indexPath {
    // Show the disclosure indicator if editing.
    //return (self.editing) ? UITableViewCellAccessoryDisclosureIndicator : UITableViewCellAccessoryNone;
	return UITableViewCellAccessoryDisclosureIndicator;
}
*/

/*
- (NSIndexPath *)tableView:(UITableView *)tv willSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    // Only allow selection if editing.
    return (self.editing) ? indexPath : nil;
}
*/

- (void)tableView:(UITableView *)tblView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
	
	//Keep track of the row selected.
	selectedIndexPath = indexPath;
	
	if(evController == nil)
		evController = [[EditViewController alloc] initWithNibName:@"EditView" bundle:nil];
	
	//Find out which field is being edited.
	switch(indexPath.section)
	{
		case 0:
			evController.keyOfTheFieldToEdit = @"logDate";
			evController.nameOfTheFieldToEdit = @"Log Date";
			evController.editValue = logentryObj.logDate;
			break;
		case 1:
			evController.keyOfTheFieldToEdit = @"logDesc";
			evController.nameOfTheFieldToEdit = @"Log Description";
			evController.editValue = logentryObj.logDesc;
			break;
		case 2:
			evController.keyOfTheFieldToEdit = @"odoBeg";
			evController.nameOfTheFieldToEdit = @"Beginning Odometer";
			evController.editValue = logentryObj.odoBeg;
			break;
		case 3:
			evController.keyOfTheFieldToEdit = @"odoEnd";
			evController.nameOfTheFieldToEdit = @"Ending Odometer";
			evController.editValue = logentryObj.odoEnd;
			break;
		case 4:
			evController.keyOfTheFieldToEdit = @"businessMiles";
			evController.nameOfTheFieldToEdit = @"Business Miles";
			evController.editValue = logentryObj.businessMiles;
			break;
		case 5:
			evController.keyOfTheFieldToEdit = @"personalMiles";
			evController.nameOfTheFieldToEdit = @"Personal Miles";
			evController.editValue = logentryObj.personalMiles;
			break;
	}
	
	//Object being edited.
	evController.objectToEdit = logentryObj;
	
	//Push the edit view controller on top of the stack.
	[self.navigationController pushViewController:evController animated:YES];
	
}

@end
