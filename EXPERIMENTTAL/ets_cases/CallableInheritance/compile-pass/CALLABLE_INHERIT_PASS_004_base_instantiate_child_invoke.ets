// Known issue: expected pass, but current toolchain reports ESE0221 because it incorrectly sees Base.$_instantiate in Child.
class CallableInheritPass004Base {
  static $_instantiate(factory: () => CallableInheritPass004Base): CallableInheritPass004Base {
    return factory()
  }
}

class CallableInheritPass004Child extends CallableInheritPass004Base {
  static $_invoke(): string {
    return "child-invoke"
  }
}

function main(): void {
  let base: CallableInheritPass004Base = CallableInheritPass004Base()
  arktest.assertTrue(base instanceof CallableInheritPass004Base)
  arktest.assertEQ(CallableInheritPass004Child(), "child-invoke")
}
