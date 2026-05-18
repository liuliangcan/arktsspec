// Expected runtime:
// 1
class SemRt006Parent {
  res: int = 0

  testedMethod<A>(p: A): SemRt006Parent {
    this.res = 1
    return new SemRt006Parent()
  }
}

class SemRt006Child extends SemRt006Parent {
  testedMethod(p: Object): SemRt006Child {
    this.res = 2
    return new SemRt006Child()
  }
}

let c: SemRt006Child = new SemRt006Child()
let p: SemRt006Parent = c
p.testedMethod(null)
console.info(`${c.res}`)
