// Expected runtime:
// 2
class SemRt004Parent {
  res: int = 0

  testedMethod<A>(p: A): SemRt004Parent {
    this.res = 1
    return new SemRt004Parent()
  }
}

class SemRt004Child extends SemRt004Parent {
  testedMethod(p: Object): SemRt004Child {
    this.res = 2
    return new SemRt004Child()
  }
}

let c: SemRt004Child = new SemRt004Child()
c.testedMethod(new Object())
console.info(`${c.res}`)
