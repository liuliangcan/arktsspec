// Expected runtime:
// 1
class StaticRt004Root {
  static foo(): int {
    return 1
  }
}

class StaticRt004Mid extends StaticRt004Root {}
class StaticRt004Leaf extends StaticRt004Mid {
  static callRoot(): int {
    return StaticRt004Root.foo()
  }
}

console.info(`${StaticRt004Leaf.callRoot()}`)
