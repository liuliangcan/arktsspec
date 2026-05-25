interface UnionNormCiFail003Runner {
  run(): int
}

class UnionNormCiFail003Impl1 implements UnionNormCiFail003Runner {
  run(): int {
    return 1
  }
}

class UnionNormCiFail003Impl2 implements UnionNormCiFail003Runner {
  run(): int {
    return 2
  }
}

type UnionNormCiFail003Union = UnionNormCiFail003Impl1 | UnionNormCiFail003Impl2

function badAssign(r: UnionNormCiFail003Runner): UnionNormCiFail003Union {
  // @expect-error: ESE0091 Type 'UnionNormCiFail003Runner' is not compatible with the enclosing method's return type 'UnionNormCiFail003Impl1|UnionNormCiFail003Impl2'
  return r
}
