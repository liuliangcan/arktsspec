class CallablePass004 {
  static $_instantiate(factory: () => CallablePass004, name: string): string {
    return "hello " + name
  }
}

function main(): void {
  let s: string = CallablePass004("Bob")
  arktest.assertTrue(s == "hello Bob")
}
