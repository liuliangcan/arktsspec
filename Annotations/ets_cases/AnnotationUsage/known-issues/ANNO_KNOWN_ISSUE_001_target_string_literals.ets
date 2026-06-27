// Spec says AnnotationTargets contains string literals and shows:
// @Target(["FUNCTION", "CLASS_METHOD"])
// Current compiler rejects string literal array elements and expects enum values.
@Target(["CLASS", "FUNCTION"])
@interface AnnoKnownIssue001StringTarget {}

@AnnoKnownIssue001StringTarget
class AnnoKnownIssue001Class {}

@AnnoKnownIssue001StringTarget
function annoKnownIssue001Func(): int {
  return 1
}
