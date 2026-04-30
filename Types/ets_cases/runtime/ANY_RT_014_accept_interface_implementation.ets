// Expected runtime:
// 1
interface AnyRt014I {
  a: int
}

class AnyRt014A implements AnyRt014I {
  a: int = 1
}

let x: Any = new AnyRt014A()
console.info(`${(x as AnyRt014A).a}`)
