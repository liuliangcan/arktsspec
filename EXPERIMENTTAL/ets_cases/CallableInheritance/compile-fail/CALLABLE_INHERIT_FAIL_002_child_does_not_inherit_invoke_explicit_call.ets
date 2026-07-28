// @expect-error: Static member $_invoke is not inherited and cannot be accessed through Child. Known issue: current toolchain compiles and runs successfully.
class CallableInheritFail002Base {
  static $_invoke(): string {
    return "base"
  }
}

class CallableInheritFail002Child extends CallableInheritFail002Base {}

function main(): void {
  CallableInheritFail002Child.$_invoke()
}
