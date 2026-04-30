function id<T>(x: T): T {
  return x
}

function main(): void {
  let x: null = id<null>(null)
  arktest.assertTrue(x == null)
}
