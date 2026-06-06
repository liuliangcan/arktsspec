interface I {
  f1: string
  f2: number
}

function main(): void {
  let obj: I = { f1: "a", f2: 1 }
  arktest.assertTrue(obj.f1 == "a")
  arktest.assertTrue(obj.f2 == 1)
}
