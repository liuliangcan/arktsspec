// Expected runtime:
// 1
class StaticRt003Base {
  static foo(): int {
    return 1
  }
}

class StaticRt003Child extends StaticRt003Base {
  static callBase(): int {
    return StaticRt003Base.foo()
  }
}

console.info(`${StaticRt003Child.callBase()}`)
