@interface AnnoFail016Marker {}

// @expect-error: No whitespace is allowed between '@' and the annotation name.
@ AnnoFail016Marker
class AnnoFail016Class {}
