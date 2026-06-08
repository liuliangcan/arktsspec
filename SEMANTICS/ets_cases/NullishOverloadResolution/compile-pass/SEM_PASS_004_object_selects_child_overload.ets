class SemPass004Parent {
  res: int = 0

  testedMethod<A>(p: A): SemPass004Parent {
    this.res = 1
    return new SemPass004Parent()
  }
}

class SemPass004Child extends SemPass004Parent {
  testedMethod(p: Object): SemPass004Child {
    this.res = 2
    return new SemPass004Child()
  }
}

function main(): void {
  let c: SemPass004Child = new SemPass004Child()
  c.testedMethod(new Object())
  arktest.assertTrue(c.res == 2)
}
