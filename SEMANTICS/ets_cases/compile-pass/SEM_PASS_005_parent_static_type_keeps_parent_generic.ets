class SemPass005Parent {
  res: int = 0

  testedMethod<A>(p: A): SemPass005Parent {
    this.res = 1
    return new SemPass005Parent()
  }
}

class SemPass005Child extends SemPass005Parent {
  testedMethod(p: Object): SemPass005Child {
    this.res = 2
    return new SemPass005Child()
  }
}

function main(): void {
  let c: SemPass005Child = new SemPass005Child()
  let p: SemPass005Parent = c
  p.testedMethod(new Object())
  arktest.assertTrue(c.res == 1)
}
