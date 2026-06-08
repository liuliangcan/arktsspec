let str: string = "hello"

function main(): void {
  let a: number[] = [str.length, 11]
  arktest.assertTrue(a[0] == 5)
  arktest.assertTrue(a[1] == 11)
}
