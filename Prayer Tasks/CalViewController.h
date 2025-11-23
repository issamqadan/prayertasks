/*
     File: RootViewController.h 
 Abstract: Table view controller used to display the events associated with the default calendar.
  
 */


#import <UIKit/UIKit.h>
//#import <EventKit/EventKit.h>
//#import <EventKitUI/EventKitUI.h>

@interface CalViewController : UITableViewController <UINavigationBarDelegate, UITableViewDelegate, 
EKEventEditViewDelegate, UINavigationControllerDelegate, UIActionSheetDelegate> 
{
	EKEventViewController *detailViewController;
	EKEventStore *eventStore;
	EKCalendar *defaultCalendar;
	NSMutableArray *eventsList;
    NSArray *allCalendars;
}

@property (nonatomic, retain) EKEventStore *eventStore;
@property (nonatomic, retain) EKCalendar *defaultCalendar;
@property (nonatomic, retain) NSMutableArray *eventsList;
@property (nonatomic, retain) EKEventViewController *detailViewController;
@property (nonatomic, retain) NSArray *allCalendars;

- (NSArray *) fetchEventsForToday;
-(NSArray *)fetchEventsForADay:(NSDate *)aDay;
- (IBAction) addEvent:(id)sender;

@end
