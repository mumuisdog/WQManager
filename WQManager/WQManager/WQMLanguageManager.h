#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

extern NSNotificationName const WQMLanguageDidChangeNotification;

@interface WQMLanguageManager : NSObject

+ (instancetype)sharedManager;

@property (nonatomic, copy, readonly) NSString *languageCode;
@property (nonatomic, strong, readonly) NSLocale *locale;

+ (NSString *)simplifiedChinese;
+ (NSString *)traditionalChinese;
+ (NSString *)english;

- (void)setLanguageCode:(NSString *)languageCode;
/// What the welcome screen switches to: English from Chinese, and from English
/// the Chinese used last (or, before any choice, the one the system prefers).
- (NSString *)alternateLanguageCode;
/// The name of a bundled document in the current language: "SAFETY" in English,
/// "SAFETY_zh-Hans" or "SAFETY_zh-Hant" in Chinese.
- (NSString *)documentNameForResource:(NSString *)resource;
- (NSString *)localizedStringForKey:(NSString *)key fallback:(NSString *)fallback;
- (NSString *)formattedByteCount:(unsigned long long)byteCount;
/// `date` in the given styles, in the app's language rather than the system's.
- (NSString *)formattedDate:(NSDate *)date dateStyle:(NSDateFormatterStyle)dateStyle
                  timeStyle:(NSDateFormatterStyle)timeStyle;
/// `date` with a template such as "MMMd" or a fixed format, in the app's language.
- (NSString *)formattedDate:(NSDate *)date template:(nullable NSString *)dateTemplate
                     format:(nullable NSString *)dateFormat;

@end

static inline NSString *WQML(NSString *key, NSString *fallback)
{
    return [[WQMLanguageManager sharedManager] localizedStringForKey:key fallback:fallback];
}

static inline NSString *WQMFormatBytes(unsigned long long byteCount)
{
    return [[WQMLanguageManager sharedManager] formattedByteCount:byteCount];
}

/// A date in the app's language (it can differ from the system's).
static inline NSString *WQMFormatDate(NSDate *_Nullable date, NSDateFormatterStyle dateStyle,
                                      NSDateFormatterStyle timeStyle)
{
    return date ? [[WQMLanguageManager sharedManager] formattedDate:date dateStyle:dateStyle timeStyle:timeStyle] : @"";
}

NS_ASSUME_NONNULL_END

