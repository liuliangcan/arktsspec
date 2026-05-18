// Expected runtime:
// 1
class SemRt002Parent {
  res: int = 0

  testedMethod<A>(p: A): SemRt002Parent {
    this.res = 1
    return new SemRt002Parent()
  }
}

class SemRt002Child extends SemRt002Parent {
  testedMethod(p: Object): SemRt002Child {
    this.res = 2
    return new SemRt002Child()
  }
}

let c: SemRt002Child = new SemRt002Child()
c.testedMethod(undefined)
console.info(`${c.res}`)
