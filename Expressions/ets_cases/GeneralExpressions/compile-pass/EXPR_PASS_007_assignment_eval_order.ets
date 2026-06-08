class A_7 {
  tag: string = ""
  constructor(s: string) { this.tag = s }
}
function f_7(s: string): A_7 {
  return new A_7(s)
}
function main(): void {
  let result = f_7("left").tag = f_7("middle").tag = f_7("right").tag
  arktest.assertTrue(result == "right")
}
