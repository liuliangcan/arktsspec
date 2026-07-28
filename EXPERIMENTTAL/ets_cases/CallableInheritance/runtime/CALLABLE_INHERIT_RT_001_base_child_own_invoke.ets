class CallableInheritRt001Base {
  static $_invoke(): string {
    return "base-invoke"
  }
}

class CallableInheritRt001Child extends CallableInheritRt001Base {
  static $_invoke(): string {
    return "child-invoke"
  }
}

function main(): void {
  console.log(CallableInheritRt001Base())
  console.log(CallableInheritRt001Child())
}
