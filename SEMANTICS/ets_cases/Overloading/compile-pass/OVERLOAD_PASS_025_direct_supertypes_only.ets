interface OverloadPass025I {
  foo(p: string): string {
    return 'interface-string'
  }
}

class OverloadPass025Base implements OverloadPass025I {
  foo(p: number): string {
    return 'base-number'
  }

  foo(p: string): string {
    return 'base-string'
  }
}

class OverloadPass025Middle extends OverloadPass025Base {
  foo(p: boolean): string {
    return 'middle-boolean'
  }
}

class OverloadPass025Derived extends OverloadPass025Middle {
  foo(p: int): string {
    return 'derived-int'
  }
}

function main(): void {
  let v: OverloadPass025Derived = new OverloadPass025Derived()
  arktest.assertEQ(v.foo(25), 'derived-int')
  arktest.assertEQ(v.foo(true), 'middle-boolean')
  arktest.assertEQ(v.foo('ark'), 'base-string')
}
