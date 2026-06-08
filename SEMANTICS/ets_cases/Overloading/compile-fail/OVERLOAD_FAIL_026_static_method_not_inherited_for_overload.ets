class OverloadFail026Base {
  static select(p: int): string {
    return 'base-int'
  }
}

class OverloadFail026Derived extends OverloadFail026Base {
  static select(p: string): string {
    return 'derived-string'
  }
}

// KNOWN_ISSUE: spec expects no fallback to inherited static method because the static overload set uses only methods directly defined in the class; current WSL compiler resolves the base static method and passes.
let overloadFail026Value: string = OverloadFail026Derived.select(26)
