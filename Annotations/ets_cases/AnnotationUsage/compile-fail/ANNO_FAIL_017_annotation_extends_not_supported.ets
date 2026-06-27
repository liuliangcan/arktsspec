@interface AnnoFail017Base {}

// @expect-error: Annotation cannot be extended because annotation inheritance is not supported.
@interface AnnoFail017Child extends AnnoFail017Base {}
