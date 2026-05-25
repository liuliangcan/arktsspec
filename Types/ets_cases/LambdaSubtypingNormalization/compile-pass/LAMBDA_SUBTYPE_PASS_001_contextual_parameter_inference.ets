function main(): void {
  let idObject: (p: Object) => Object = p => p
  let inc: (p: int) => int = p => p + 1

  arktest.assertEQ(idObject('ark') as string, 'ark')
  arktest.assertEQ(inc(1), 2)
}
