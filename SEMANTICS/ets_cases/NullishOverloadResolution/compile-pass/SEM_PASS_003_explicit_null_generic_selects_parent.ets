class SemPass003Parent {
  res: int = 0

  testedMethod<A>(p: A): SemPass003Parent {
    this.res = 1
    return new SemPass003Parent()
  }
}

class SemPass003Child extends SemPass003Parent {
  testedMethod(p: Object): SemPass003Child {
    this.res = 2
    return new SemPass003Child()
  }
}

function main(): void {
  let c: SemPass003Child = new SemPass003Child()
  c.testedMethod<null>(null)
  arktest.assertTrue(c.res == 1)
}
