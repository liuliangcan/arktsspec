class UnionNormCiFail001Base {
  foo(): int {
    return 1
  }
}

class UnionNormCiFail001Derived extends UnionNormCiFail001Base {
  bar(): int {
    return 2
  }
}

type UnionNormCiFail001Union = UnionNormCiFail001Base | UnionNormCiFail001Derived

function useDerivedOnly(u: UnionNormCiFail001Union): int {
  // @expect-error: ESE0087 Property 'bar' does not exist on type 'UnionNormCiFail001Base'
  return u.bar()
}
