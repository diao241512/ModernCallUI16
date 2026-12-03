#import <UIKit/UIKit.h>

@interface PHCallViewController : UIViewController
@end

@interface ModernCallOverlayView : UIView
@property (nonatomic, strong) UIVisualEffectView *blurContainer;
@property (nonatomic, strong) UILabel *titleBadge;
@end

@implementation ModernCallOverlayView

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.userInteractionEnabled = NO;
        self.backgroundColor = [UIColor clearColor];
        [self setupModernGlassCard];
    }
    return self;
}

- (void)setupModernGlassCard {
    // 顶部 iOS 27 风格灵动毛玻璃状态胶囊
    UIBlurEffect *blur = [UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemUltraThinMaterialDark];
    self.blurContainer = [[UIVisualEffectView alloc] initWithEffect:blur];
    self.blurContainer.layer.cornerRadius = 22.0;
    self.blurContainer.layer.masksToBounds = YES;
    self.blurContainer.layer.borderWidth = 0.8;
    self.blurContainer.layer.borderColor = [UIColor colorWithWhite:1.0 alpha:0.22].CGColor;
    self.blurContainer.translatesAutoresizingMaskIntoConstraints = NO;
    [self addSubview:self.blurContainer];

    self.titleBadge = [[UILabel alloc] init];
    self.titleBadge.text = @"HD Spatial Call";
    self.titleBadge.font = [UIFont systemFontOfSize:13 weight:UIFontWeightSemibold];
    self.titleBadge.textColor = [UIColor colorWithWhite:1.0 alpha:0.9];
    self.titleBadge.textAlignment = NSTextAlignmentCenter;
    self.titleBadge.translatesAutoresizingMaskIntoConstraints = NO;
    [self.blurContainer.contentView addSubview:self.titleBadge];

    [NSLayoutConstraint activateConstraints:@[
        [self.blurContainer.topAnchor constraintEqualToAnchor:self.safeAreaLayoutGuide.topAnchor constant:10],
        [self.blurContainer.centerXAnchor constraintEqualToAnchor:self.centerXAnchor],
        [self.blurContainer.heightAnchor constraintEqualToConstant:36],
        [self.blurContainer.widthAnchor constraintEqualToConstant:156],

        [self.titleBadge.centerXAnchor constraintEqualToAnchor:self.blurContainer.contentView.centerXAnchor],
        [self.titleBadge.centerYAnchor constraintEqualToAnchor:self.blurContainer.contentView.centerYAnchor]
    ]];
}

@end

%hook PHCallViewController

- (void)viewDidLoad {
    %orig;
    if (![self.view viewWithTag:27270]) {
        ModernCallOverlayView *overlay = [[ModernCallOverlayView alloc] initWithFrame:self.view.bounds];
        overlay.tag = 27270;
        overlay.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        [self.view addSubview:overlay];
    }
}

- (void)viewDidLayoutSubviews {
    %orig;
    UIView *overlay = [self.view viewWithTag:27270];
    if (overlay) {
        [self.view bringSubviewToFront:overlay];
    }
    // 为原生底部按钮补充圆角玻璃层次感
    for (UIView *sub in self.view.subviews) {
        if ([sub isKindOfClass:[UIButton class]] && sub.frame.size.width > 55) {
            sub.layer.shadowColor = [UIColor blackColor].CGColor;
            sub.layer.shadowOpacity = 0.25;
            sub.layer.shadowRadius = 12.0;
            sub.layer.shadowOffset = CGSizeMake(0, 6);
        }
    }
}

%end
