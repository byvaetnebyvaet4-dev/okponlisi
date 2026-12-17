#import <UIKit/UIKit.h>
#import <substrate.h>

static CGFloat const kYOffset = 20.0;

%hook SBHomeScreenViewController

- (void)viewDidLayoutSubviews {
    %orig;

    for (UIView *subview in self.view.subviews) {
        if ([NSStringFromClass([subview class]) containsString:@"DynamicIsland"]) {
            CGRect frame = subview.frame;
            frame.origin.y += kYOffset;
            subview.frame = frame;
        }
    }
}

%end
