// Expected runtime:
// 1
class SemRt005Parent {
  res: int = 0

  testedMethod<A>(p: A): SemRt005Parent {
    this.res = 1
    return new SemRt005Parent()
  }
}

class SemRt005Child extends SemRt005Parent {
  testedMethod(p: Object): SemRt005Child {
    this.res = 2
    return new SemRt005Child()
  }
}

let c: SemRt005Child = new SemRt005Child()
let p: SemRt005Parent = c
p.testedMethod(new Object())
console.info(`${c.res}`)
