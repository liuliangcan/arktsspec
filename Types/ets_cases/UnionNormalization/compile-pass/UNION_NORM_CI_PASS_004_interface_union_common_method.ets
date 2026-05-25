interface UnionNormCiPass004I1 {
  run(): int
  onlyI1(): int
}

interface UnionNormCiPass004I2 {
  run(): int
  onlyI2(): int
}

class UnionNormCiPass004Impl implements UnionNormCiPass004I1, UnionNormCiPass004I2 {
  run(): int {
    return 1
  }

  onlyI1(): int {
    return 11
  }

  onlyI2(): int {
    return 22
  }
}

type UnionNormCiPass004Union = UnionNormCiPass004I1 | UnionNormCiPass004I2

function useCommon(u: UnionNormCiPass004Union): int {
  return u.run()
}

function main(): void {
  let u: UnionNormCiPass004Union = new UnionNormCiPass004Impl()
  arktest.assertEQ(useCommon(u), 1)
}
