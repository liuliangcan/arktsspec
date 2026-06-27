@Target([AnnotationTargets.FUNCTION])
@interface AnnoFail014FunctionOnly {}

// @expect-error: Annotation is used outside the contexts specified by @Target.
@AnnoFail014FunctionOnly
class AnnoFail014Class {}
