function main(): void {
  let b = typeof (1 as byte)
  arktest.assertTrue(b == "byte" || b == "number")
  let s = typeof (1 as short)
  arktest.assertTrue(s == "short" || s == "number")
  let i = typeof (1 as int)
  arktest.assertTrue(i == "int" || i == "number")
  let f = typeof (1 as float)
  arktest.assertTrue(f == "float" || f == "number")
  let d = typeof (1 as double)
  arktest.assertTrue(d == "double" || d == "number")
}
