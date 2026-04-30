function stringify<T extends Object>(x: T): string {
  return x.toString()
}

function main(): void {
  let s: string = stringify<string>("abc")
  arktest.assertTrue(s == "abc")
}
