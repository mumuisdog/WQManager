#import "WQMConsentStore.h"
#import "WQMLanguageManager.h"
#import "WQMProjectLinks.h"

static NSString *const kWQMAcceptedDisclaimerVersion = @"WQMAcceptedDisclaimerVersion";

@interface WQMDisclaimerSection ()
@property (nonatomic, readwrite) WQMDisclaimerSectionKind kind;
@property (nonatomic, copy, readwrite, nullable) NSString *title;
@property (nonatomic, copy, readwrite) NSArray<NSString *> *items;
@end

@implementation WQMDisclaimerSection

+ (instancetype)kind:(WQMDisclaimerSectionKind)kind title:(nullable NSString *)title items:(NSArray<NSString *> *)items
{
    WQMDisclaimerSection *section = [self new];
    section.kind = kind;
    section.title = title;
    section.items = items;
    return section;
}

@end

@interface WQMDisclaimerPoint ()
@property (nonatomic, copy, readwrite) NSString *title;
@property (nonatomic, copy, readwrite) NSString *detail;
@property (nonatomic, copy, readwrite) NSString *symbolName;
@property (nonatomic, readwrite) WQMDisclaimerPointTone tone;
@end

@implementation WQMDisclaimerPoint

+ (instancetype)symbol:(NSString *)symbol tone:(WQMDisclaimerPointTone)tone title:(NSString *)title detail:(NSString *)detail
{
    WQMDisclaimerPoint *point = [self new];
    point.symbolName = symbol;
    point.tone = tone;
    point.title = title;
    point.detail = detail;
    return point;
}

@end

@implementation WQMConsentStore

// Bump together with the text below: every user accepts the new text once.
+ (NSString *)currentDisclaimerVersion
{
    return @"2026-12-02-v2";
}

+ (NSString *)currentDisclaimerDate
{
    return @"2026-12-02";
}

+ (NSArray<WQMDisclaimerSection *> *)disclaimerSections
{
    if ([[WQMLanguageManager sharedManager].languageCode isEqualToString:[WQMLanguageManager english]]) {
        return @[
            [WQMDisclaimerSection kind:WQMDisclaimerSectionKindWarning title:nil items:@[
                WQM_APP_NAME @" is experimental open-source software that can read, copy, modify, replace, or delete app data. **Using it can cause data loss.**",
                @"**You are responsible** for data loss, account issues, app failures, or other damage caused by using this software.",
            ]],
            [WQMDisclaimerSection kind:WQMDisclaimerSectionKindUserDuty title:@"What you need to do" items:@[
                @"**Keep an independent backup** of important data first.",
                @"**Close the target app completely** during backup, restore, replace, and cleanup.",
                @"**Check the selected items and the confirmation** before cleanup, replacement, or restore.",
                @"Moving files of data shared by several apps (an App Group) to the bin **affects every app that shares it**.",
            ]],
            [WQMDisclaimerSection kind:WQMDisclaimerSectionKindLimitation title:@"What " WQM_APP_NAME @" can't do" items:@[
                @"A successful restore **does not bring back** login state, purchases, the Keychain (saved passwords), or data shared by several apps (App Groups).",
                @"System data, system caches, crash reports, and the Keychain are **outside its scope**.",
            ]],
            [WQMDisclaimerSection kind:WQMDisclaimerSectionKindNote title:nil items:@[
                WQM_APP_NAME @" is not affiliated with Apple or the developers of the apps it manages.",
            ]],
        ];
    }
    if (self.traditionalChinese) {
        return @[
            [WQMDisclaimerSection kind:WQMDisclaimerSectionKindWarning title:nil items:@[
                WQM_APP_NAME @" 是實驗性開放原始碼軟體，可讀取、拷貝、修改、取代或刪除 App 資料，**可能造成資料遺失**。",
                @"因使用本軟體造成的資料遺失、帳號問題、App 故障或其他損失，**由你自行負責**。",
            ]],
            [WQMDisclaimerSection kind:WQMDisclaimerSectionKindUserDuty title:@"你需要做的" items:@[
                @"請先為重要資料**保留獨立備份**。",
                @"備份、回復、取代與清理時，**完全關閉目標 App**。",
                @"清理、取代或回復前，**檢查所選項目與確認訊息**。",
                @"將多個 App 共享的資料（App Group）移到垃圾桶，**會影響所有共享的 App**。",
            ]],
            [WQMDisclaimerSection kind:WQMDisclaimerSectionKindLimitation title:WQM_APP_NAME @" 的限制" items:@[
                @"成功回復**不代表能取回**登入狀態、購買項目、鑰匙圈（儲存的密碼）或多個 App 共享的資料（App Group）。",
                @"系統資料、系統快取、當機報告與鑰匙圈**不在處理範圍內**。",
            ]],
            [WQMDisclaimerSection kind:WQMDisclaimerSectionKindNote title:nil items:@[
                WQM_APP_NAME @" 與 Apple 或所管理 App 的開發者無關。",
            ]],
        ];
    }
    return @[
        [WQMDisclaimerSection kind:WQMDisclaimerSectionKindWarning title:nil items:@[
            WQM_APP_NAME @" 是实验性开源软件，可以读取、复制、修改、替换或删除 App 数据，**操作可能导致数据丢失**。",
            @"因使用本软件导致的数据丢失、账号异常、App 故障或其他损失，**由你自行承担**。",
        ]],
        [WQMDisclaimerSection kind:WQMDisclaimerSectionKindUserDuty title:@"你需要做的" items:@[
            @"重要数据先**另外保留一份独立备份**。",
            @"备份、恢复、替换和清理时，**先完全关闭目标 App**。",
            @"清理、替换和恢复前，**核对选中的项目和确认提示**。",
            @"把多个 App 共用的数据（App Group）移到回收站，**会影响所有共用它的 App**。",
        ]],
        [WQMDisclaimerSection kind:WQMDisclaimerSectionKindLimitation title:WQM_APP_NAME @" 做不到的" items:@[
            @"恢复成功**不代表能找回**登录状态、购买记录、钥匙串（Keychain，保存的密码）或多个 App 共用的数据（App Group）。",
            @"系统数据、系统缓存、崩溃日志和钥匙串**不在处理范围内**。",
        ]],
        [WQMDisclaimerSection kind:WQMDisclaimerSectionKindNote title:nil items:@[
            WQM_APP_NAME @" 与 Apple 及被管理的 App 开发者无关联。",
        ]],
    ];
}

+ (BOOL)english
{
    return [[WQMLanguageManager sharedManager].languageCode isEqualToString:[WQMLanguageManager english]];
}

+ (BOOL)traditionalChinese
{
    return [[WQMLanguageManager sharedManager].languageCode isEqualToString:[WQMLanguageManager traditionalChinese]];
}

+ (NSArray<WQMDisclaimerPoint *> *)disclaimerPoints
{
    if (self.english) {
        return @[
            [WQMDisclaimerPoint symbol:@"exclamationmark.triangle" tone:WQMDisclaimerPointToneRed
                                 title:@"Data loss can happen"
                                detail:WQM_APP_NAME @" is experimental open-source software that reads, copies, modifies, replaces, or deletes app data."],
            [WQMDisclaimerPoint symbol:@"person.crop.circle.badge.checkmark" tone:WQMDisclaimerPointToneOrange
                                 title:@"You're responsible"
                                detail:@"For data loss, account issues, app failures, or other damage caused by using it."],
            [WQMDisclaimerPoint symbol:@"archivebox" tone:WQMDisclaimerPointToneBlue
                                 title:@"Keep your own backup"
                                detail:@"Back up important data another way first."],
            [WQMDisclaimerPoint symbol:@"xmark.app" tone:WQMDisclaimerPointToneIndigo
                                 title:@"Quit the target app first"
                                detail:@"It must not be running during backup, restore, replace, or cleanup."],
            [WQMDisclaimerPoint symbol:@"checklist" tone:WQMDisclaimerPointToneGreen
                                 title:@"Check before you confirm"
                                detail:@"Review the selected items and the confirmation before cleanup, replace, or restore."],
            [WQMDisclaimerPoint symbol:@"square.stack.3d.up" tone:WQMDisclaimerPointToneTeal
                                 title:@"Shared data affects every app"
                                detail:@"Moving data shared by several apps (an App Group) to the bin affects every app that shares it."],
            [WQMDisclaimerPoint symbol:@"key" tone:WQMDisclaimerPointTonePurple
                                 title:@"Some things can't come back"
                                detail:@"A restore does not bring back login state, purchases, the Keychain (saved passwords), or App Group data."],
        ];
    }
    if (self.traditionalChinese) {
        return @[
            [WQMDisclaimerPoint symbol:@"exclamationmark.triangle" tone:WQMDisclaimerPointToneRed
                                 title:@"可能會遺失資料"
                                detail:WQM_APP_NAME @" 是實驗性開放原始碼軟體，會讀寫、取代或刪除 App 資料。"],
            [WQMDisclaimerPoint symbol:@"person.crop.circle.badge.checkmark" tone:WQMDisclaimerPointToneOrange
                                 title:@"你需自行負責"
                                detail:@"因使用而造成的資料遺失、帳號問題、App 故障或其他損失。"],
            [WQMDisclaimerPoint symbol:@"archivebox" tone:WQMDisclaimerPointToneBlue
                                 title:@"保留自己的備份"
                                detail:@"請先以其他方式備份重要資料。"],
            [WQMDisclaimerPoint symbol:@"xmark.app" tone:WQMDisclaimerPointToneIndigo
                                 title:@"請先關閉目標 App"
                                detail:@"備份、回復、取代或清理時，App 不能在執行中。"],
            [WQMDisclaimerPoint symbol:@"checklist" tone:WQMDisclaimerPointToneGreen
                                 title:@"確認前先檢查"
                                detail:@"清理、取代或回復前，請檢查所選項目與訊息。"],
            [WQMDisclaimerPoint symbol:@"square.stack.3d.up" tone:WQMDisclaimerPointToneTeal
                                 title:@"共享資料會受影響"
                                detail:@"將多個 App 共享的資料（App Group）移到垃圾桶，會影響所有共享的 App。"],
            [WQMDisclaimerPoint symbol:@"key" tone:WQMDisclaimerPointTonePurple
                                 title:@"部分內容無法回復"
                                detail:@"登入狀態、購買項目、鑰匙圈（儲存的密碼）與 App Group 資料無法取回。"],
        ];
    }
    return @[
        [WQMDisclaimerPoint symbol:@"exclamationmark.triangle" tone:WQMDisclaimerPointToneRed
                             title:@"操作可能导致数据丢失"
                            detail:WQM_APP_NAME @" 是实验性开源软件，会读取、复制、修改、替换或删除 App 数据。"],
        [WQMDisclaimerPoint symbol:@"person.crop.circle.badge.checkmark" tone:WQMDisclaimerPointToneOrange
                             title:@"后果由你自行承担"
                            detail:@"因使用本软件导致的数据丢失、账号异常、App 故障或其他损失。"],
        [WQMDisclaimerPoint symbol:@"archivebox" tone:WQMDisclaimerPointToneBlue
                             title:@"先另外保留一份备份"
                            detail:@"重要数据请先用其他方式独立备份。"],
        [WQMDisclaimerPoint symbol:@"xmark.app" tone:WQMDisclaimerPointToneIndigo
                             title:@"先完全关闭目标 App"
                            detail:@"备份、恢复、替换和清理时，目标 App 不能在运行。"],
        [WQMDisclaimerPoint symbol:@"checklist" tone:WQMDisclaimerPointToneGreen
                             title:@"核对后再确认"
                            detail:@"清理、替换和恢复前，检查选中的项目和确认提示。"],
        [WQMDisclaimerPoint symbol:@"square.stack.3d.up" tone:WQMDisclaimerPointToneTeal
                             title:@"共用数据会一起受影响"
                            detail:@"把多个 App 共用的数据（App Group）移到回收站，会影响所有共用它的 App。"],
        [WQMDisclaimerPoint symbol:@"key" tone:WQMDisclaimerPointTonePurple
                             title:@"有些东西恢复不了"
                            detail:@"登录状态、购买记录、钥匙串（保存的密码）和 App Group 数据，恢复也找不回。"],
    ];
}

+ (NSString *)disclaimerFootnote
{
    if (self.english) {
        return @"System data, system caches, crash reports, and the Keychain are out of scope. " WQM_APP_NAME @" is not affiliated with Apple or the developers of the apps it manages.";
    }
    if (self.traditionalChinese) {
        return @"系統資料、系統快取、當機報告與鑰匙圈不在處理範圍內。" WQM_APP_NAME @" 與 Apple 或所管理 App 的開發者無關。";
    }
    return @"系统数据、系统缓存、崩溃日志和钥匙串不在处理范围内。" WQM_APP_NAME @" 与 Apple 及被管理的 App 开发者无关联。";
}

+ (NSString *)disclaimerText
{
    NSMutableArray<NSString *> *blocks = [NSMutableArray new];
    for (WQMDisclaimerSection *section in self.disclaimerSections) {
        NSMutableArray<NSString *> *lines = [NSMutableArray new];
        if (section.title.length) [lines addObject:section.title];
        BOOL bullets = section.kind == WQMDisclaimerSectionKindUserDuty ||
            section.kind == WQMDisclaimerSectionKindLimitation;
        for (NSString *item in section.items) {
            NSString *plain = [item stringByReplacingOccurrencesOfString:@"**" withString:@""];
            [lines addObject:bullets ? [@"• " stringByAppendingString:plain] : plain];
        }
        [blocks addObject:[lines componentsJoinedByString:@"\n"]];
    }
    return [blocks componentsJoinedByString:@"\n\n"];
}

+ (BOOL)hasAcceptedCurrentDisclaimer
{
    NSString *accepted = [NSUserDefaults.standardUserDefaults stringForKey:kWQMAcceptedDisclaimerVersion];
    return [accepted isEqualToString:self.currentDisclaimerVersion];
}

+ (BOOL)acceptedOlderDisclaimer
{
    NSString *accepted = [NSUserDefaults.standardUserDefaults stringForKey:kWQMAcceptedDisclaimerVersion];
    return accepted.length > 0 && ![accepted isEqualToString:self.currentDisclaimerVersion];
}

+ (void)acceptCurrentDisclaimer
{
    [NSUserDefaults.standardUserDefaults setObject:self.currentDisclaimerVersion
                                            forKey:kWQMAcceptedDisclaimerVersion];
}

+ (void)resetConsent
{
    [NSUserDefaults.standardUserDefaults removeObjectForKey:kWQMAcceptedDisclaimerVersion];
}

@end
