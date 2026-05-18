// Expected runtime:
// 1
class SemRt003Parent {
  res: int = 0

  testedMethod<A>(p: A): SemRt003Parent {
    this.res = 1
    return new SemRt003Parent()
  }
}

class SemRt003Child extends SemRt003Parent {
  testedMethod(p: Object): SemRt003Child {
    this.res = 2
    return new SemRt003Child()
  }
}

let c: SemRt003Child = new SemRt003Child()
c.testedMethod<null>(null)
console.info(`${c.res}`)
