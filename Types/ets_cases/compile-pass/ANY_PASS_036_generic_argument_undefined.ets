function id<T>(x: T): T {
  return x
}

function main(): void {
  let x: undefined = id<undefined>(undefined)
  arktest.assertTrue(x == undefined)
}
