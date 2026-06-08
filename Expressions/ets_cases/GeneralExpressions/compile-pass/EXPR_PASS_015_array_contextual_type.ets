function foo(x: number[]): void {}
function bar(): string[] {
  return ["a", "b"]
}
function main(): void {
  let a: number[] = [1, 2, 3]
  arktest.assertTrue(a.length == 3)
  let b: number[]
  b = [4, 5, 6]
  arktest.assertTrue(b[0] == 4)
  foo([1, 2, 3])
  let r = bar()
  arktest.assertTrue(r.length == 2)
}
