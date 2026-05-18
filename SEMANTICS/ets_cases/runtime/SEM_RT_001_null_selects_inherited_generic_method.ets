// Expected runtime:
// 1
class SemRt001Parent {
  res: int = 0

  testedMethod<A>(p: A): SemRt001Parent {
    this.res = 1
    return new SemRt001Parent()
  }
}

class SemRt001Child extends SemRt001Parent {
  testedMethod(p: Object): SemRt001Child {
    this.res = 2
    return new SemRt001Child()
  }
}

let c: SemRt001Child = new SemRt001Child()
c.testedMethod(null)
console.info(`${c.res}`)
