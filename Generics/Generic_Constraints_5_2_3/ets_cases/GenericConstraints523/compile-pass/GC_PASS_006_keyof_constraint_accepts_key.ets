class A {
  f1: number = 0
  f2: string = ''
  f3: boolean = false
}

class B<T extends keyof A> {}

function main(): void {
  let x: B<'f1'> = new B<'f1'>()
  arktest.assertTrue(x != null)
}
