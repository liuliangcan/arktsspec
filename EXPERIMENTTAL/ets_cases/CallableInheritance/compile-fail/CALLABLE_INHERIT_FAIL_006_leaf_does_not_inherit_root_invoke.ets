// @expect-error: Static $_invoke does not propagate through a multi-level inheritance chain. Known issue: current toolchain compiles and runs successfully.
class CallableInheritFail006Root {
  static $_invoke(): string {
    return "root"
  }
}

class CallableInheritFail006Middle extends CallableInheritFail006Root {}
class CallableInheritFail006Leaf extends CallableInheritFail006Middle {}

function main(): void {
  CallableInheritFail006Leaf()
}
