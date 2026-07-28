class CallableInheritRt004Base {
  static $_instantiate(factory: () => CallableInheritRt004Base): CallableInheritRt004Base {
    return factory()
  }
}

class CallableInheritRt004Child extends CallableInheritRt004Base {
  static $_instantiate(factory: () => CallableInheritRt004Child): CallableInheritRt004Child {
    return factory()
  }
}

function main(): void {
  console.log(CallableInheritRt004Base() instanceof CallableInheritRt004Base)
  console.log(CallableInheritRt004Child() instanceof CallableInheritRt004Child)
}
