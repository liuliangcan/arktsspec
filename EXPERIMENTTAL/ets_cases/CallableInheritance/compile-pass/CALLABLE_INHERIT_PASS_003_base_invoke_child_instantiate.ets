// Known issue: expected pass, but current toolchain reports ESE0221 because it incorrectly sees Base.$_invoke in Child.
class CallableInheritPass003Base {
  static $_invoke(): string {
    return "base-invoke"
  }
}

class CallableInheritPass003Child extends CallableInheritPass003Base {
  static $_instantiate(factory: () => CallableInheritPass003Child): CallableInheritPass003Child {
    return factory()
  }
}

function main(): void {
  arktest.assertEQ(CallableInheritPass003Base(), "base-invoke")
  let child: CallableInheritPass003Child = CallableInheritPass003Child()
  arktest.assertTrue(child instanceof CallableInheritPass003Child)
}
