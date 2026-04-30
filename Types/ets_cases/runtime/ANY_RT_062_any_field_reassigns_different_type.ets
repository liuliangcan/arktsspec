// Expected runtime:
// x
class AnyRt062A {
  value: Any = 1
}

let a = new AnyRt062A()
a.value = "x"
console.info(`${a.value}`)
