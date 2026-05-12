interface A {
  f1: string
  f2: number
}

function keepKey<T extends keyof A>(x: T): T {
  return x
}

function main(): void {
  let k: keyof A = "f2"
  let y: keyof A = keepKey<keyof A>(k)
  arktest.assertTrue(y == "f2")
}
