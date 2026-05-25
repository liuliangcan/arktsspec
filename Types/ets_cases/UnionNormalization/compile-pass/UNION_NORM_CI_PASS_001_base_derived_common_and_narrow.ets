class UnionNormCiPass001Base {
  foo(): int {
    return 1
  }
}

class UnionNormCiPass001Derived extends UnionNormCiPass001Base {
  bar(): int {
    return 2
  }
}

type UnionNormCiPass001Union = UnionNormCiPass001Base | UnionNormCiPass001Derived

function useCommon(u: UnionNormCiPass001Union): int {
  return u.foo()
}

function useNarrow(u: UnionNormCiPass001Union): int {
  if (u instanceof UnionNormCiPass001Derived) {
    return u.bar()
  }
  return u.foo()
}

function main(): void {
  arktest.assertEQ(useCommon(new UnionNormCiPass001Base()), 1)
  arktest.assertEQ(useCommon(new UnionNormCiPass001Derived()), 1)
  arktest.assertEQ(useNarrow(new UnionNormCiPass001Derived()), 2)
}
