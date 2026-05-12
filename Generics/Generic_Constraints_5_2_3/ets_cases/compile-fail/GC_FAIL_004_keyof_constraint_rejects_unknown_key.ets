// @expect-error: Type argument '"f0"' should be a subtype of '"f1"|"f2"' constraint
class A {
  f1: number = 0
  f2: string = ''
}

class B<T extends keyof A> {}

let x: B<'f0'> = new B<'f0'>()
