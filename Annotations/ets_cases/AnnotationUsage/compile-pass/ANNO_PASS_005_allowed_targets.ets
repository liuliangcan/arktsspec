@Retention("SOURCE")
@interface AnnoPass005Mark {}

@AnnoPass005Mark
type AnnoPass005Alias = string

@AnnoPass005Mark
let annoPass005Top: int = 1

@AnnoPass005Mark
function annoPass005Func(@AnnoPass005Mark p: @AnnoPass005Mark string): string {
  return p
}

@AnnoPass005Mark
interface AnnoPass005Interface {
  @AnnoPass005Mark
  method(): void
}

@AnnoPass005Mark
class AnnoPass005Class implements AnnoPass005Interface {
  @AnnoPass005Mark
  field: int = 1

  @AnnoPass005Mark
  method(): void {}
}

function main(): void {
  let local: @AnnoPass005Mark string = annoPass005Func("ok")
  let lambda: (p: string) => string = @AnnoPass005Mark (p: string): string => p
  arktest.assertEQ(local, "ok")
  arktest.assertEQ(lambda("lambda"), "lambda")
}
