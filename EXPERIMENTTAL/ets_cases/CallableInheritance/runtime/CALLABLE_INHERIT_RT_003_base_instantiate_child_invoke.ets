// Known issue: expected pass, but current toolchain reports ESE0221 because it incorrectly sees Base.$_instantiate in Child.
class CallableInheritRt003Base {
  static $_instantiate(factory: () => CallableInheritRt003Base): CallableInheritRt003Base {
    return factory()
  }
}

class CallableInheritRt003Child extends CallableInheritRt003Base {
  static $_invoke(): string {
    return "child-invoke"
  }
}

function main(): void {
  console.log(CallableInheritRt003Base() instanceof CallableInheritRt003Base)
  console.log(CallableInheritRt003Child())
}
