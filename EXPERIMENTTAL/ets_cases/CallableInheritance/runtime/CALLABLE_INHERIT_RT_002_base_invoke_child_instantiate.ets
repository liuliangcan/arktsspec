// Known issue: expected pass, but current toolchain reports ESE0221 because it incorrectly sees Base.$_invoke in Child.
class CallableInheritRt002Base {
  static $_invoke(): string {
    return "base-invoke"
  }
}

class CallableInheritRt002Child extends CallableInheritRt002Base {
  static $_instantiate(factory: () => CallableInheritRt002Child): CallableInheritRt002Child {
    return factory()
  }
}

function main(): void {
  console.log(CallableInheritRt002Base())
  console.log(CallableInheritRt002Child() instanceof CallableInheritRt002Child)
}
