@Target([AnnotationTargets.CLASS, AnnotationTargets.FUNCTION])
@interface AnnoPass007Api {}

@AnnoPass007Api
class AnnoPass007Class {}

@AnnoPass007Api
function annoPass007Func(): int {
  return 7
}

function main(): void {
  arktest.assertEQ(annoPass007Func(), 7)
  arktest.assertTrue(new AnnoPass007Class() instanceof AnnoPass007Class)
}
