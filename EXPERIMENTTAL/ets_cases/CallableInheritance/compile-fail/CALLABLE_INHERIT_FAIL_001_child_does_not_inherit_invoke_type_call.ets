// @expect-error: Child has no directly declared static $_invoke or $_instantiate and is not callable. Known issue: current toolchain compiles and runs successfully.
class CallableInheritFail001Base {
  static $_invoke(): string {
    return "base"
  }
}

class CallableInheritFail001Child extends CallableInheritFail001Base {}

function main(): void {
  CallableInheritFail001Child()
}
