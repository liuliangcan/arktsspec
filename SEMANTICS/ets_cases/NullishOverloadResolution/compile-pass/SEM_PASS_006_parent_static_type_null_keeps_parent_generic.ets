class SemPass006Parent {
  res: int = 0

  testedMethod<A>(p: A): SemPass006Parent {
    this.res = 1
    return new SemPass006Parent()
  }
}

class SemPass006Child extends SemPass006Parent {
  testedMethod(p: Object): SemPass006Child {
    this.res = 2
    return new SemPass006Child()
  }
}

function main(): void {
  let c: SemPass006Child = new SemPass006Child()
  let p: SemPass006Parent = c
  p.testedMethod(null)
  arktest.assertTrue(c.res == 1)
}
