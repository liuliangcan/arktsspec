// @expect-error: Target can annotate only annotation declarations.
@Target([AnnotationTargets.CLASS])
class AnnoFail019Class {}
