class UnionNormCiPass005Class {
  id(): int {
    return 1
  }
}

interface UnionNormCiPass005Interface {
  id(): int
}

class UnionNormCiPass005Impl implements UnionNormCiPass005Interface {
  id(): int {
    return 2
  }
}

type UnionNormCiPass005Union = UnionNormCiPass005Class | UnionNormCiPass005Interface

function useCommon(u: UnionNormCiPass005Union): int {
  return u.id()
}

function main(): void {
  arktest.assertEQ(useCommon(new UnionNormCiPass005Class()), 1)
  arktest.assertEQ(useCommon(new UnionNormCiPass005Impl()), 2)
}
