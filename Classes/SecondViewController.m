//
//  SecondViewController.m
//  MileMarker1
//
//  Created by Jeffrey S. Groby on 1/15/10.
//  Copyright 2010 The Develüpe Group LLC. All rights reserved.
//

#import "SecondViewController.h"


@implementation SecondViewController

- (IBAction)backButtonPressed:(id)sender {
	[self dismissModalViewControllerAnimated:YES];
}

-(IBAction) softwareUpdate {
	[[UIApplication sharedApplication] openURL:[NSURL URLWithString: @"http://develupe.com/support/milemarker1"]];
}

-(IBAction) moreInfo {
	[[UIApplication sharedApplication] openURL:[NSURL URLWithString: @"http://develupe.com/milemarker1"]];
}

- (void)didReceiveMemoryWarning {
	// Releases the view if it doesn't have a superview.
    [super didReceiveMemoryWarning];
	
	// Release any cached data, images, etc that aren't in use.
}

- (void)viewDidUnload {
	// Release any retained subviews of the main view.
	// e.g. self.myOutlet = nil;
}

- (void)dealloc {
    [super dealloc];
}


@end
