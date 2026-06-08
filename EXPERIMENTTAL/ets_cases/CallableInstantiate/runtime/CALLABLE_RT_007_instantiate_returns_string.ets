// Expected runtime:
// hello Bob
class CallableRt007 {
  static $_instantiate(factory: () => CallableRt007, name: string): string {
    return "hello " + name
  }
}

let s: string = CallableRt007("Bob")
console.info(s)
