class SemPass001Parent {
  res: int = 0

  testedMethod<A>(p: A): SemPass001Parent {
    this.res = 1
    return new SemPass001Parent()
  }
}

class SemPass001Child extends SemPass001Parent {
  testedMethod(p: Object): SemPass001Child {
    this.res = 2
    return new SemPass001Child()
  }
}

function main(): void {
  let c: SemPass001Child = new SemPass001Child()
  c.testedMethod(null)
  arktest.assertTrue(c.res == 1)
}
