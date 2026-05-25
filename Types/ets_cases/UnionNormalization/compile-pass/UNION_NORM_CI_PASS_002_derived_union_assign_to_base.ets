class UnionNormCiPass002Base {
  id(): int {
    return 0
  }
}

class UnionNormCiPass002Derived1 extends UnionNormCiPass002Base {
  id(): int {
    return 1
  }
}

class UnionNormCiPass002Derived2 extends UnionNormCiPass002Base {
  id(): int {
    return 2
  }
}

type UnionNormCiPass002Union = UnionNormCiPass002Derived1 | UnionNormCiPass002Derived2

function toBase(u: UnionNormCiPass002Union): UnionNormCiPass002Base {
  return u
}

function main(): void {
  let b1: UnionNormCiPass002Base = toBase(new UnionNormCiPass002Derived1())
  let b2: UnionNormCiPass002Base = toBase(new UnionNormCiPass002Derived2())
  arktest.assertEQ(b1.id(), 1)
  arktest.assertEQ(b2.id(), 2)
}
