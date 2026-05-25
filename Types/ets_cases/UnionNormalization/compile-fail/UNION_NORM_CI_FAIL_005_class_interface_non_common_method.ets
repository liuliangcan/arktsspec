class UnionNormCiFail005Class {
  id(): int {
    return 1
  }

  classOnly(): int {
    return 11
  }
}

interface UnionNormCiFail005Interface {
  id(): int
}

type UnionNormCiFail005Union = UnionNormCiFail005Class | UnionNormCiFail005Interface

function useNonCommon(u: UnionNormCiFail005Union): int {
  // @expect-error: ESE0244 Member type must be the same for all union objects.
  return u.classOnly()
}
