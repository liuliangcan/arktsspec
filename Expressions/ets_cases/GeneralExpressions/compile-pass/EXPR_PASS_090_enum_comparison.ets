enum Color_90 { Red, Green, Blue }
function main(): void {
  let a = Color_90.Red < Color_90.Green
  arktest.assertTrue(a)
  let b = Color_90.Blue > Color_90.Red
  arktest.assertTrue(b)
}
