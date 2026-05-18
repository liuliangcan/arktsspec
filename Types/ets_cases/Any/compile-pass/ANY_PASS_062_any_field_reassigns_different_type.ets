class AnyPass062A {
  value: Any = 1
}

function main(): void {
  let a = new AnyPass062A()
  a.value = "x"
  arktest.assertTrue(a.value == "x")
}
