// @expect-error: Child callable signatures contain only Child declarations; int must not match Base.$_invoke. Known issue: current toolchain falls back to the base signature.
class CallableInheritFail003Base {
  static $_invoke(value: int): int {
    return value
  }
}

class CallableInheritFail003Child extends CallableInheritFail003Base {
  static $_invoke(value: string): string {
    return value
  }
}

function main(): void {
  CallableInheritFail003Child(1)
}
