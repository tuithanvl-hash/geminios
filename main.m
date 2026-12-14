#import <UIKit/UIKit.h>
#import <WebKit/WebKit.h>

@interface RootVC : UIViewController <WKNavigationDelegate>
@property (nonatomic, strong) WKWebView *web;
@property (nonatomic, assign) CGFloat kbH;
@end

@implementation RootVC

- (void)viewDidLoad {
    [super viewDidLoad];
    UIColor *bg = [UIColor colorWithRed:0.980 green:0.976 blue:0.961 alpha:1];
    self.view.backgroundColor = bg;
    self.web = [[WKWebView alloc] initWithFrame:CGRectZero configuration:[[WKWebViewConfiguration alloc] init]];
    self.web.navigationDelegate = self;
    self.web.opaque = NO;
    self.web.backgroundColor = bg;
    self.web.scrollView.bounces = NO;
    [self.view addSubview:self.web];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardChanged:)
        name:UIKeyboardWillChangeFrameNotification object:nil];
    [self loadPage];
}

- (void)dealloc { [[NSNotificationCenter defaultCenter] removeObserver:self]; }

- (void)loadPage {
    NSURL *url = [[NSBundle mainBundle] URLForResource:@"index" withExtension:@"html"];
    if (url) [self.web loadFileURL:url allowingReadAccessToURL:[url URLByDeletingLastPathComponent]];
}

- (void)keyboardChanged:(NSNotification *)n {
    CGRect end = [n.userInfo[UIKeyboardFrameEndUserInfoKey] CGRectValue];
    CGRect r = [self.view convertRect:end fromView:nil];
    self.kbH = MAX(0, CGRectGetMaxY(self.view.bounds) - r.origin.y);
    [self.view setNeedsLayout];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    CGFloat top = self.topLayoutGuide.length;
    CGRect b = self.view.bounds;
    self.web.frame = CGRectMake(0, top, b.size.width, MAX(0, b.size.height - top - self.kbH));
}

// iPad 4 chỉ có 1GB RAM: nếu tiến trình web bị hệ thống tắt thì tải lại trang
- (void)webViewWebContentProcessDidTerminate:(WKWebView *)webView { [self loadPage]; }

- (UIStatusBarStyle)preferredStatusBarStyle { return UIStatusBarStyleDefault; }
- (UIInterfaceOrientationMask)supportedInterfaceOrientations { return UIInterfaceOrientationMaskAll; }

@end

@interface AppDelegate : UIResponder <UIApplicationDelegate>
@property (nonatomic, strong) UIWindow *window;
@end

@implementation AppDelegate
- (BOOL)application:(UIApplication *)app didFinishLaunchingWithOptions:(NSDictionary *)opts {
    self.window = [[UIWindow alloc] initWithFrame:[UIScreen mainScreen].bounds];
    self.window.rootViewController = [[RootVC alloc] init];
    [self.window makeKeyAndVisible];
    return YES;
}
@end

int main(int argc, char *argv[]) {
    @autoreleasepool {
        return UIApplicationMain(argc, argv, nil, NSStringFromClass([AppDelegate class]));
    }
}
