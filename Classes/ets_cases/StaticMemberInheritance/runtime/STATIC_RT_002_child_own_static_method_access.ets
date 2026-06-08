// Expected runtime:
// 2
class StaticRt002Base {
  static foo(): int {
    return 1
  }
}

class StaticRt002Child extends StaticRt002Base {
  static foo(p: string): int {
    return 2
  }
}

console.info(`${StaticRt002Child.foo("x")}`)
