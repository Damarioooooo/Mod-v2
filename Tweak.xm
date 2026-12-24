#import <UIKit/UIKit.h>
#import <objc/runtime.h>
#import "control_api.h"
@interface FR3Overlay : NSObject
@property(nonatomic,strong) UIWindow *window;
@property(nonatomic,strong) UIView *panel;
@property(nonatomic,assign) float speed;
@property(nonatomic,assign) BOOL speedEnabled;
@end
@implementation FR3Overlay
- (void)build {
 if (self.window) return;
 self.window = [[UIWindow alloc] initWithFrame:UIScreen.mainScreen.bounds]; self.window.windowLevel = UIWindowLevelAlert + 1; self.window.backgroundColor = UIColor.clearColor;
 UIViewController *vc = [UIViewController new]; vc.view.backgroundColor = UIColor.clearColor; self.window.rootViewController = vc;
 self.panel = [[UIView alloc] initWithFrame:CGRectMake(18,120,260,220)]; self.panel.backgroundColor = [UIColor colorWithWhite:0.08 alpha:0.94]; self.panel.layer.cornerRadius = 14;
 UILabel *title = [[UILabel alloc] initWithFrame:CGRectMake(14,8,230,30)]; title.text = @"Fun Run 3 — Mod Controls"; title.textColor = UIColor.whiteColor; title.font = [UIFont boldSystemFontOfSize:15]; [self.panel addSubview:title];
 [self addSwitch:@"No Clip" y:48 action:^(BOOL v){ FR3SetNoClip(v); }];
 [self addSwitch:@"Auto Powerups" y:92 action:^(BOOL v){ FR3SetAutoPowerups(v); }];
 UILabel *speed = [[UILabel alloc] initWithFrame:CGRectMake(14,136,230,20)]; speed.text = @"Speed multiplier (1×–5×)"; speed.textColor = UIColor.whiteColor; speed.font = [UIFont systemFontOfSize:12]; [self.panel addSubview:speed];
 UISlider *slider = [[UISlider alloc] initWithFrame:CGRectMake(12,158,230,28)]; slider.minimumValue=1; slider.maximumValue=5; slider.value=1; [slider addTarget:self action:@selector(speedChanged:) forControlEvents:UIControlEventValueChanged]; [self.panel addSubview:slider];
 UISwitch *toggle = [[UISwitch alloc] initWithFrame:CGRectMake(14,188,50,26)]; [toggle addTarget:self action:@selector(speedToggle:) forControlEvents:UIControlEventValueChanged]; [self.panel addSubview:toggle];
 [vc.view addSubview:self.panel]; self.window.hidden=NO;
}
- (void)addSwitch:(NSString *)name y:(CGFloat)y action:(void(^)(BOOL))action {
 UILabel *label=[[UILabel alloc] initWithFrame:CGRectMake(14,y,160,30)]; label.text=name; label.textColor=UIColor.whiteColor; [self.panel addSubview:label];
 UISwitch *sw=[[UISwitch alloc] initWithFrame:CGRectMake(196,y,50,30)]; [sw addTarget:self action:@selector(genericSwitch:) forControlEvents:UIControlEventValueChanged];
 objc_setAssociatedObject(sw, @selector(genericSwitch:), [action copy], OBJC_ASSOCIATION_COPY_NONATOMIC); [self.panel addSubview:sw];
}
- (void)genericSwitch:(UISwitch *)sw { void(^block)(BOOL)=objc_getAssociatedObject(sw,@selector(genericSwitch:)); if(block) block(sw.isOn); }
- (void)speedChanged:(UISlider *)s { self.speed=s.value; if(self.speedEnabled) FR3SetSpeedHack(YES,s.value); }
- (void)speedToggle:(UISwitch *)s { self.speedEnabled=s.isOn; FR3SetSpeedHack(s.isOn,self.speed>1?self.speed:1); }
@end
static FR3Overlay *gOverlay;
__attribute__((constructor)) static void FR3LoadOverlay(void) { dispatch_async(dispatch_get_main_queue(), ^{ gOverlay=[FR3Overlay new]; [gOverlay build]; }); }
