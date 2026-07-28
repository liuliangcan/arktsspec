// @expect-error: ESE0077 Invalid method modifier(s): a static method can't have abstract, final or override modifier.
class CallableInheritFail004Base {
  static $_invoke(): string {
    return "base"
  }
}

class CallableInheritFail004Child extends CallableInheritFail004Base {
  static override $_invoke(): string {
    return "child"
  }
}
