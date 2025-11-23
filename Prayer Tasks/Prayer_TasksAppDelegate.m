//
//  Prayer_TasksAppDelegate.m
//  Prayer Tasks
//
//  Created by Issam S Qadan on 9/18/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "Prayer_TasksAppDelegate.h"

#import "RootViewController.h"
#import "PrayerTimeViewController.h"
#import "AddPrayerEventViewController.h"

@interface Prayer_TasksAppDelegate()
-(void)showSplash;
@end

@implementation Prayer_TasksAppDelegate

@synthesize window = _window;
@synthesize managedObjectContext = __managedObjectContext;
@synthesize managedObjectModel = __managedObjectModel;
@synthesize persistentStoreCoordinator = __persistentStoreCoordinator;
@synthesize navigationController = _navigationController;
//@synthesize mainTabViewController = _mainTabViewController;

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions
{
    // Override point for customization after application launch.
    // Add the navigation controller's view to the window and display.
    
    //[self.navigationController setViewControllers:[NSArray arrayWithObject:homeViewController] animated:YES];

    //AddPrayerEventViewController *prayer = [[AddPrayerEventViewController alloc] initWithNibName:@"AddPrayerEventViewController" bundle:nil];
   
    //[prayer release];
    
    
    //[self.window addSubview:_mainTabViewController.view];
    [self.window makeKeyAndVisible];
    
    //[self.window setFrame:[[UIScreen mainScreen] bounds]];
    
    //CGRect Bounds = [[UIScreen mainScreen] bounds];
    
    //NSLog(@"Height = %1.2f", Bounds.size.height);
    
    
    //_mainTabViewController.view.window.rootViewController = self.navigationController;
    
    self.window.rootViewController = self.navigationController;
    
    RootViewController *rootViewController = (RootViewController *)[self.navigationController topViewController];
    rootViewController.curSavedSettings = [Shared getSettings];
    NSLog(@"From AppDelegate = %@", [rootViewController.curSavedSettings toString]);
    
    [Shared setRootViewController:rootViewController];
    
    [self showSplash];
    
    return YES;
}

-(void)showSplash
{
    NSLog(@"ScreenHeight=%1.2f", [Shared getScreenHeight]);
    UIView *splashView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 320, [Shared getScreenHeight])];
    NSString *defaultFile = [Shared getScreenHeight]<500?@"Default.png":@"Default-568h";
    splashView.backgroundColor = [UIColor colorWithPatternImage:[UIImage imageNamed:defaultFile]];
    splashView.tag = 1997;
    
    UIActivityIndicatorView *_waiting = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:UIActivityIndicatorViewStyleWhite];
    _waiting.frame = CGRectMake(1, 60,_waiting.frame.size.width,_waiting.frame.size.height);
    [_waiting startAnimating];
    _waiting.tag = 1998;
     splashView.alpha = 1.0;
    [splashView addSubview:_waiting];
    
    [self.window addSubview:splashView];
    [splashView release];
    [_waiting release];
    
    [UIView beginAnimations:@"ShowPrayer" context:nil];
    [UIView setAnimationDuration:2.0];
    
    splashView.alpha = 0.0;
        
    [UIView setAnimationCurve:UIViewAnimationCurveEaseInOut];
    [UIView commitAnimations];
    
    [self performSelector:@selector(removeSplash:) withObject:nil afterDelay:2.0f];
}

-(void)removeSplash:(id)sender
{
    UIView *splashView = [self.window viewWithTag:1997];
    UIActivityIndicatorView *_waiting =(UIActivityIndicatorView *)[splashView viewWithTag:1998];
    [_waiting startAnimating];
    [_waiting removeFromSuperview];
    [splashView removeFromSuperview];
}

- (void)applicationWillResignActive:(UIApplication *)application
{
    /*
     Sent when the application is about to move from active to inactive state. This can occur for certain types of temporary interruptions (such as an incoming phone call or SMS message) or when the user quits the application and it begins the transition to the background state.
     Use this method to pause ongoing tasks, disable timers, and throttle down OpenGL ES frame rates. Games should use this method to pause the game.
     */
}

- (void)applicationDidEnterBackground:(UIApplication *)application
{
    /*
     Use this method to release shared resources, save user data, invalidate timers, and store enough application state information to restore your application to its current state in case it is terminated later. 
     If your application supports background execution, this method is called instead of applicationWillTerminate: when the user quits.
     */
}

- (void)applicationWillEnterForeground:(UIApplication *)application
{
    /*
     Called as part of the transition from the background to the inactive state; here you can undo many of the changes made on entering the background.
     */
}

- (void)applicationDidBecomeActive:(UIApplication *)application
{
    
    RootViewController *rootViewController = (RootViewController *)[self.navigationController topViewController];
    if ([rootViewController class] == [RootViewController class])
    {
        [rootViewController refresh];
    }
    
    /*rootViewController.prayerDate = [NSDate date];
    rootViewController.calEventsVC.curDate = [NSDate date];
    rootViewController.DataNavigator.curDate = [NSDate date];
    [rootViewController.DataNavigator updateDateLabels];
    
    [rootViewController scrollToCurrentHour];
    [rootViewController insertTimePointer];
    
    [rootViewController.calEventsVC addEventsBlocks : [NSDate date]];*/
    
    /*
     Restart any tasks that were paused (or not yet started) while the application was inactive. If the application was previously in the background, optionally refresh the user interface.
     */
}

- (void)applicationWillTerminate:(UIApplication *)application
{
    // Saves changes in the application's managed object context before the application terminates.
    [self saveContext];
}

- (void)dealloc
{
    [_window release];
    [__managedObjectContext release];
    [__managedObjectModel release];
    [__persistentStoreCoordinator release];
    [_navigationController release];
    [super dealloc];
}

- (void)awakeFromNib
{
   
    RootViewController *rootViewController = (RootViewController *)[self.navigationController topViewController];
    
    //rootViewController.managedObjectContext = self.managedObjectContext;
    //[rootViewController ];
    
    //PrayerTimeViewController *pv = (PrayerTimeViewController *)[self.navigationController topViewController];
}



- (void)saveContext
{
    NSError *error = nil;
    NSManagedObjectContext *managedObjectContext = self.managedObjectContext;
    if (managedObjectContext != nil)
    {
        if ([managedObjectContext hasChanges] && ![managedObjectContext save:&error])
        {
            /*
             Replace this implementation with code to handle the error appropriately.
             
             abort() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development. If it is not possible to recover from the error, display an alert panel that instructs the user to quit the application by pressing the Home button.
             */
            NSLog(@"Unresolved error %@, %@", error, [error userInfo]);
            abort();
        } 
    }
}

#pragma mark - Core Data stack

/**
 Returns the managed object context for the application.
 If the context doesn't already exist, it is created and bound to the persistent store coordinator for the application.
 */
- (NSManagedObjectContext *)managedObjectContext
{
    if (__managedObjectContext != nil)
    {
        return __managedObjectContext;
    }
    
    NSPersistentStoreCoordinator *coordinator = [self persistentStoreCoordinator];
    if (coordinator != nil)
    {
        __managedObjectContext = [[NSManagedObjectContext alloc] init];
        [__managedObjectContext setPersistentStoreCoordinator:coordinator];
    }
    return __managedObjectContext;
}

/**
 Returns the managed object model for the application.
 If the model doesn't already exist, it is created from the application's model.
 */
- (NSManagedObjectModel *)managedObjectModel
{
    if (__managedObjectModel != nil)
    {
        return __managedObjectModel;
    }
    NSURL *modelURL = [[NSBundle mainBundle] URLForResource:@"Prayer_Tasks" withExtension:@"momd"];
    __managedObjectModel = [[NSManagedObjectModel alloc] initWithContentsOfURL:modelURL];    
    return __managedObjectModel;
}

/**
 Returns the persistent store coordinator for the application.
 If the coordinator doesn't already exist, it is created and the application's store added to it.
 */
- (NSPersistentStoreCoordinator *)persistentStoreCoordinator
{
    if (__persistentStoreCoordinator != nil)
    {
        return __persistentStoreCoordinator;
    }
    
    NSURL *storeURL = [[self applicationDocumentsDirectory] URLByAppendingPathComponent:@"Prayer_Tasks.sqlite"];
    
    NSError *error = nil;
    __persistentStoreCoordinator = [[NSPersistentStoreCoordinator alloc] initWithManagedObjectModel:[self managedObjectModel]];
    if (![__persistentStoreCoordinator addPersistentStoreWithType:NSSQLiteStoreType configuration:nil URL:storeURL options:nil error:&error])
    {
        /*
         Replace this implementation with code to handle the error appropriately.
         
         abort() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development. If it is not possible to recover from the error, display an alert panel that instructs the user to quit the application by pressing the Home button.
         
         Typical reasons for an error here include:
         * The persistent store is not accessible;
         * The schema for the persistent store is incompatible with current managed object model.
         Check the error message to determine what the actual problem was.
         
         
         If the persistent store is not accessible, there is typically something wrong with the file path. Often, a file URL is pointing into the application's resources directory instead of a writeable directory.
         
         If you encounter schema incompatibility errors during development, you can reduce their frequency by:
         * Simply deleting the existing store:
         [[NSFileManager defaultManager] removeItemAtURL:storeURL error:nil]
         
         * Performing automatic lightweight migration by passing the following dictionary as the options parameter: 
         [NSDictionary dictionaryWithObjectsAndKeys:[NSNumber numberWithBool:YES], NSMigratePersistentStoresAutomaticallyOption, [NSNumber numberWithBool:YES], NSInferMappingModelAutomaticallyOption, nil];
         
         Lightweight migration will only work for a limited set of schema changes; consult "Core Data Model Versioning and Data Migration Programming Guide" for details.
         
         */
        NSLog(@"Unresolved error %@, %@", error, [error userInfo]);
        abort();
    }    
    
    return __persistentStoreCoordinator;
}

#pragma mark - Application's Documents directory

/**
 Returns the URL to the application's Documents directory.
 */
- (NSURL *)applicationDocumentsDirectory
{
    return [[[NSFileManager defaultManager] URLsForDirectory:NSDocumentDirectory inDomains:NSUserDomainMask] lastObject];
}

@end
