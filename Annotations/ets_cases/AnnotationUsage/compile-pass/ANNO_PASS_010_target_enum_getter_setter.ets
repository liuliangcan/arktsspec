@Target([AnnotationTargets.ENUMERATION, AnnotationTargets.CLASS_GETTER, AnnotationTargets.CLASS_SETTER])
@interface AnnoPass010Target {}

@AnnoPass010Target
enum AnnoPass010Enum {
  A
}

class AnnoPass010Class {
  private v: int = 10

  @AnnoPass010Target
  get value(): int {
    return this.v
  }

  @AnnoPass010Target
  set value(x: int) {
    this.v = x
  }
}

function main(): void {
  let c: AnnoPass010Class = new AnnoPass010Class()
  c.value = 11
  arktest.assertEQ(c.value, 11)
}
