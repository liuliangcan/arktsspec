class OverloadPass023C1 {}
class OverloadPass023C2 extends OverloadPass023C1 {}

class OverloadPass023A {
  foo(c: OverloadPass023C2): string {
    return 'A.C2'
  }

  foo(c: OverloadPass023C1): string {
    return 'A.C1'
  }
}

class OverloadPass023B extends OverloadPass023A {
  override foo(c: OverloadPass023C2): string {
    return 'B.C2'
  }
}

function main(): void {
  let a: OverloadPass023A = new OverloadPass023B()
  arktest.assertEQ(a.foo(new OverloadPass023C2()), 'B.C2')
  arktest.assertEQ(a.foo(new OverloadPass023C1()), 'A.C1')
}
