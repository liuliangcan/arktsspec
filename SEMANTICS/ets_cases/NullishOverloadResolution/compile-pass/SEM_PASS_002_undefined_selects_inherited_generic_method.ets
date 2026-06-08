class SemPass002Parent {
  res: int = 0

  testedMethod<A>(p: A): SemPass002Parent {
    this.res = 1
    return new SemPass002Parent()
  }
}

class SemPass002Child extends SemPass002Parent {
  testedMethod(p: Object): SemPass002Child {
    this.res = 2
    return new SemPass002Child()
  }
}

function main(): void {
  let c: SemPass002Child = new SemPass002Child()
  c.testedMethod(undefined)
  arktest.assertTrue(c.res == 1)
}
