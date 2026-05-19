// Expected runtime:
// true
// true
class CallableRt008Base {
  static $_instantiate(factory: () => CallableRt008Base): CallableRt008Base {
    return factory()
  }
}

class CallableRt008Child extends CallableRt008Base {
  static $_instantiate(factory: () => CallableRt008Child): CallableRt008Child {
    return factory()
  }
}

let base: CallableRt008Base = CallableRt008Base()
let child: CallableRt008Child = CallableRt008Child()
console.info(`${base instanceof CallableRt008Base}`)
console.info(`${child instanceof CallableRt008Child}`)
