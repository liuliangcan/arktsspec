class Exotic<T extends 'aa' | 'bb'> {}

function main(): void {
  let x: Exotic<'aa'> = new Exotic<'aa'>()
  arktest.assertTrue(x != null)
}
