enum StringEnum { A = "a", B = "b", C = "c" }

function main(): void {
  let s: string = "" + StringEnum.A
  arktest.assertTrue(s == "a")
}
