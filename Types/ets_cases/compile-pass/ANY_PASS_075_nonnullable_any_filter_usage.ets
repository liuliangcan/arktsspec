function takeNonNullish(x: NonNullable<Any>): NonNullable<Any> {
  return x
}

function main(): void {
  let x = takeNonNullish(1)
  arktest.assertTrue(x == 1)
}
