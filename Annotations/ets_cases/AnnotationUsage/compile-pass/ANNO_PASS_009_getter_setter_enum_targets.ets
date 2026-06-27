@Retention("SOURCE")
@interface AnnoPass009Mark {}

@AnnoPass009Mark
enum AnnoPass009Enum {
  A,
  B
}

class AnnoPass009Class {
  private v: int = 0

  @AnnoPass009Mark
  get value(): int {
    return this.v
  }

  @AnnoPass009Mark
  set value(x: int) {
    this.v = x
  }
}

function main(): void {
  let c: AnnoPass009Class = new AnnoPass009Class()
  c.value = 9
  arktest.assertEQ(c.value, 9)
}
