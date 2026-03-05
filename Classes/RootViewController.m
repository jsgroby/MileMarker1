//
//  RootViewController.m
//  MileMarker1
//
//  Created by Jeffrey S. Groby on 1/15/10.
//  Copyright 2010 The Develüpe Group LLC. All rights reserved.
//

#import "RootViewController.h"
#import "LogEntry.h"
#import "AddViewController.h"
#import "DetailViewController.h"
#import "SecondViewController.h"

static sqlite3 *database = nil;


@implementation RootViewController

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return [appDelegate.logentryArray count];
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    static NSString *CellIdentifier = @"Cell";
    
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    if (cell == nil) {
        cell = [[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleValue2 reuseIdentifier:CellIdentifier] autorelease];		
    }
	
	//Get the object from the array.
	LogEntry *logentryObj = [appDelegate.logentryArray objectAtIndex:indexPath.row];
	
	//Set the names of the labels.
	[[cell textLabel] setTextAlignment:UITextAlignmentLeft];
	cell.textLabel.text = logentryObj.logDate;
	cell.detailTextLabel.text = logentryObj.logDesc;
	cell.accessoryType = UITableViewCellAccessoryDetailDisclosureButton;
    
    // Set up the cell
    return cell;
}


- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    // Navigation logic -- create and push a new view controller
	
	if(dvController == nil) 
		dvController = [[DetailViewController alloc] initWithNibName:@"DetailView" bundle:nil];
	
	LogEntry *logentryObj = [appDelegate.logentryArray objectAtIndex:indexPath.row];
	
	//Get the detail view data if it does not exists.
	//We only load the data we initially want and keep on loading as we need.
	[logentryObj hydrateDetailViewData];
	
	dvController.logentryObj = logentryObj;
	
	[self.navigationController pushViewController:dvController animated:YES];
	
}



- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.navigationItem.leftBarButtonItem = self.editButtonItem;
	
	self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] 
											 initWithBarButtonSystemItem:UIBarButtonSystemItemAdd 
											 target:self action:@selector(add_Clicked:)];
	
	appDelegate = (MileMarkerAppDelegate *)[[UIApplication sharedApplication] delegate];
	
	self.title = @"MileMarker1";
}


- (void)tableView:(UITableView *)tv commitEditingStyle:(UITableViewCellEditingStyle)editingStyle 
forRowAtIndexPath:(NSIndexPath *)indexPath {
	
	if(editingStyle == UITableViewCellEditingStyleDelete) {
		
		//Get the object to delete from the array.
		LogEntry *logentryObj = [appDelegate.logentryArray objectAtIndex:indexPath.row];
		[appDelegate removeLogEntry:logentryObj];
		
		//Delete the object from the table.
		[self.tableView deleteRowsAtIndexPaths:[NSArray arrayWithObject:indexPath] withRowAnimation:UITableViewRowAnimationFade];
	}
}


/*
// Override to support conditional editing of the list
- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath {
    // Return NO if you do not want the specified item to be editable.
    return YES;
}
*/


/*
// Override to support rearranging the list
- (void)tableView:(UITableView *)tableView moveRowAtIndexPath:(NSIndexPath *)fromIndexPath toIndexPath:(NSIndexPath *)toIndexPath {
}
*/


/*
// Override to support conditional rearranging of the list
- (BOOL)tableView:(UITableView *)tableView canMoveRowAtIndexPath:(NSIndexPath *)indexPath {
    // Return NO if you do not want the item to be re-orderable.
    return YES;
}
*/

- (IBAction)infoButtonPressed:(id)sender;
{
	SecondViewController *second = [[SecondViewController alloc] initWithNibName:nil bundle:nil];
	
	second.modalTransitionStyle = UIModalTransitionStyleFlipHorizontal;
	[self presentModalViewController:second animated:YES];
	
	[second release];
}

- (NSString *)dataFilePath:(NSString *)theFile {
	NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
	NSString *documentsDirectory = [paths objectAtIndex:0];
	return [documentsDirectory stringByAppendingPathComponent:theFile];
}

// Displays an email composition interface inside the application. Populates all the Mail fields. 
-(void)displayComposerSheet {
	
	//Write out changes to data before generating report.
	[appDelegate.logentryArray makeObjectsPerformSelector:@selector(saveAllData)];
	
	if (sqlite3_open([[self dataFilePath:@"mmdb.sqlite"] UTF8String], &database) !=SQLITE_OK) {
		sqlite3_close(database);
		NSAssert(0, @"Failed to open DB");
	}
	NSString *query = @"SELECT * FROM logentries ORDER BY pk";
	sqlite3_stmt *statement;
	FILE *fp;
	if (sqlite3_prepare_v2(database, [query UTF8String], -1, &statement, nil) == SQLITE_OK) {
		fp = fopen([[self dataFilePath:@"milemarker1-report.csv"] UTF8String], "w");
		fprintf(fp, "Log Date, Description, Odo Begin, Odo End, Business, Personal \n");
		while (sqlite3_step(statement) == SQLITE_ROW) {
			fprintf(fp, "%s, %s, %s, %s, %s, %s \n",
			 (char *)sqlite3_column_text(statement, 1),
			 (char *)sqlite3_column_text(statement, 2),
			 (char *)sqlite3_column_text(statement, 3),
			 (char *)sqlite3_column_text(statement, 4),
			 (char *)sqlite3_column_text(statement, 5),
			 (char *)sqlite3_column_text(statement, 6));
			 
		}
		sqlite3_finalize(statement);
		fclose(fp);
	}
	sqlite3_close(database);
	
	
	MFMailComposeViewController *picker = [[MFMailComposeViewController alloc] init];
	picker.mailComposeDelegate = self;
	
	[picker setSubject:@"Your MileMarker1 Report!"];
	
	
	// Set up recipients
	//NSArray *toRecipients = [NSArray arrayWithObject:@"first@example.com"]; 
	//NSArray *ccRecipients = [NSArray arrayWithObjects:@"second@example.com", @"third@example.com", nil]; 
	//NSArray *bccRecipients = [NSArray arrayWithObject:@"fourth@example.com"]; 
	
	//[picker setToRecipients:toRecipients];
	//[picker setCcRecipients:ccRecipients];	
	//[picker setBccRecipients:bccRecipients];
	
	// Attach an image to the email
	//NSString *path = [[NSBundle mainBundle] pathForResource:@"results" ofType:@"csv" inDirectory:@"Documents"];
    //NSData *myData = [NSData dataWithContentsOfFile:path];
	
	//NSDate *h=[NSDate date];
	//NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
	//[formatter setDateFormat:@"hh:mm:ss dd-MM-yy"];
	//[formatter setDateFormat:@"yyyy-MM-dd"];
	//[formatter setTimeStyle:NSDateFormatterShortStyle];
	//[formatter setDateStyle:NSDateFormatterNoStyle];
	//NSString *stringFromDate = [formatter stringFromDate:h];
	//NSLog(@"%@", stringFromDate);
	
	NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
	NSString *documentsDirectory = [paths objectAtIndex:0];
	NSString *getFilePath = [documentsDirectory stringByAppendingPathComponent:@"milemarker1-report.csv"];
	//NSLog(@"%@",getFilePath);
	NSData *myData = [NSData dataWithContentsOfFile:getFilePath];
	[picker addAttachmentData:myData mimeType:@"test/csv" fileName:@"milemarker1-report.csv"];
	
	// Fill out the email body text
	NSString *emailBody = @"Thank you for using MileMarker1!\n\n Your latest report is attached.\n\n--\n\nReport by MileMarker1\nAvailable at http://develupe.com";
	[picker setMessageBody:emailBody isHTML:NO];
	
	[self presentModalViewController:picker animated:YES];
    [picker release];
	NSFileManager *fileManager = [NSFileManager defaultManager];
	[fileManager removeItemAtPath:getFilePath error:NULL];
}

// Dismisses the email composition interface when users tap Cancel or Send. Proceeds to update the message field with the result of the operation.
- (void)mailComposeController:(MFMailComposeViewController*)controller didFinishWithResult:(MFMailComposeResult)result error:(NSError*)error 
{	
	//message.hidden = NO;
	// Notifies users about errors associated with the interface
	//switch (result)
	//{
	//	case MFMailComposeResultCancelled:
	//		message.text = @"Result: canceled";
	//		break;
	//	case MFMailComposeResultSaved:
	//		message.text = @"Result: saved";
	//		break;
	//	case MFMailComposeResultSent:
	//		message.text = @"Result: sent";
	//		break;
	//	case MFMailComposeResultFailed:
	//		message.text = @"Result: failed";
	//		break;
	//	default:
	//		message.text = @"Result: not sent";
	//		break;
	//}
	[self dismissModalViewControllerAnimated:YES];
	
}


- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
	//Initialize the toolbar
	toolbar = [[UIToolbar alloc] init];
	toolbar.barStyle = UIBarStyleDefault;
	//Set the toolbar to fit the width of the app.
	[toolbar sizeToFit];
	//Caclulate the height of the toolbar
	CGFloat toolbarHeight = [toolbar frame].size.height;
	//Get the bounds of the parent view
	CGRect rootViewBounds = self.parentViewController.view.bounds;
	//Get the height of the parent view.
	CGFloat rootViewHeight = CGRectGetHeight(rootViewBounds);
	//Get the width of the parent view,
	CGFloat rootViewWidth = CGRectGetWidth(rootViewBounds);
	//Create a rectangle for the toolbar
	CGRect rectArea = CGRectMake(0, rootViewHeight - toolbarHeight, rootViewWidth, toolbarHeight);
	//Reposition and resize the receiver
	[toolbar setFrame:rectArea];
	//Create the toolbar buttons
	UIButton * infoDarkButtonType = [[UIButton buttonWithType:UIButtonTypeInfoLight] retain];
	infoDarkButtonType.frame = CGRectMake(0.0, 0.0, 25.0, 25.0);
	infoDarkButtonType.backgroundColor = [UIColor clearColor];
	[infoDarkButtonType addTarget:self action:@selector(infoButtonPressed:) forControlEvents:UIControlEventTouchUpInside];
	UIBarButtonItem *infoButton = [[UIBarButtonItem alloc] initWithCustomView:infoDarkButtonType];
	// The BtnSpace item creates space between the info button and report button.
	UIBarButtonItem *BtnSpace = [[UIBarButtonItem alloc]initWithBarButtonSystemItem:UIBarButtonSystemItemFlexibleSpace target:self action:nil];
	UIBarButtonItem *reportsButton = [[UIBarButtonItem alloc]
									  initWithTitle:@"Report" style:UIBarButtonItemStyleBordered target:self action:@selector(displayComposerSheet)];
	//Put the items onto the toolbar
	[toolbar setItems:[NSArray arrayWithObjects:infoButton,BtnSpace,reportsButton,nil]];
	[infoDarkButtonType release];
	[infoButton release];
	//Add the toolbar as a subview to the navigation controller.
	[self.navigationController.view addSubview:toolbar];
	//Reload the table view
	[self.tableView reloadData];
}

- (void)setEditing:(BOOL)editing animated:(BOOL)animated {
	
	[super setEditing:editing animated:animated];
    [self.tableView setEditing:editing animated:YES];
	
	//Do not let the user add if the app is in edit mode.
	if(editing)
		self.navigationItem.rightBarButtonItem.enabled = NO;
	else
		self.navigationItem.rightBarButtonItem.enabled = YES;
}




- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
}


- (void)viewWillDisappear:(BOOL)animated {
	toolbar.hidden = YES;
}
/*
- (void)viewDidDisappear:(BOOL)animated {
}
*/

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
    // Return YES for supported orientations
    return (interfaceOrientation == UIInterfaceOrientationPortrait);
}


- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning]; // Releases the view if it doesn't have a superview
    // Release anything that's not essential, such as cached data
	NSLog(@"Received Memory Warning!");
}


- (void) add_Clicked:(id)sender {
	
	if(avController == nil)
		avController = [[AddViewController alloc] initWithNibName:@"AddView" bundle:nil];
	
	if(addNavigationController == nil)
		addNavigationController = [[UINavigationController alloc] initWithRootViewController:avController];
	
	[self.navigationController presentModalViewController:addNavigationController animated:YES];
}


- (void)dealloc {
	[dvController release];
	[addNavigationController release];
	[avController release];
    [super dealloc];
}


@end

