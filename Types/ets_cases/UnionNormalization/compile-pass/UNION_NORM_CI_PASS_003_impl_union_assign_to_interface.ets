interface UnionNormCiPass003Runner {
  run(): int
}

class UnionNormCiPass003Impl1 implements UnionNormCiPass003Runner {
  run(): int {
    return 1
  }
}

class UnionNormCiPass003Impl2 implements UnionNormCiPass003Runner {
  run(): int {
    return 2
  }
}

type UnionNormCiPass003Union = UnionNormCiPass003Impl1 | UnionNormCiPass003Impl2

function toRunner(u: UnionNormCiPass003Union): UnionNormCiPass003Runner {
  return u
}

function main(): void {
  let r1: UnionNormCiPass003Runner = toRunner(new UnionNormCiPass003Impl1())
  let r2: UnionNormCiPass003Runner = toRunner(new UnionNormCiPass003Impl2())
  arktest.assertEQ(r1.run(), 1)
  arktest.assertEQ(r2.run(), 2)
}
