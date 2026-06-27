// @expect-error: AnnotationTargets value cannot be repeated in @Target.
@Target([AnnotationTargets.CLASS, AnnotationTargets.INTERFACE, AnnotationTargets.CLASS])
@interface AnnoFail013DuplicateTarget {}
