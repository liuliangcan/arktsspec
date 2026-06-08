// Expected runtime:
// 1
class StaticRt001Base {
  static foo(): int {
    return 1
  }
}

console.info(`${StaticRt001Base.foo()}`)
