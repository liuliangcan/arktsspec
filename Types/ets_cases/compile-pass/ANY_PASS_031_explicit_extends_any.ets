function id<T extends Any>(x: T): T {
  return x
}

function main(): void {
  let x: int = id<int>(1)
  arktest.assertTrue(x == 1)
}
