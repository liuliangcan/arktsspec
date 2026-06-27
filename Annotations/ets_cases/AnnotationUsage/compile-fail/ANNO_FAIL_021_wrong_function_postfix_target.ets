@interface AnnoFail021Mark {}

// @expect-error: Annotation is not allowed after a function signature.
function annoFail021() @AnnoFail021Mark {}
