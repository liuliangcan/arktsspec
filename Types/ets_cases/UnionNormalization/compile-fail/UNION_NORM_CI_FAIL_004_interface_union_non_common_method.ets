interface UnionNormCiFail004I1 {
  run(): int
  onlyI1(): int
}

interface UnionNormCiFail004I2 {
  run(): int
  onlyI2(): int
}

type UnionNormCiFail004Union = UnionNormCiFail004I1 | UnionNormCiFail004I2

function useNonCommon(u: UnionNormCiFail004Union): int {
  // @expect-error: ESE0244 Member type must be the same for all union objects.
  return u.onlyI1()
}
