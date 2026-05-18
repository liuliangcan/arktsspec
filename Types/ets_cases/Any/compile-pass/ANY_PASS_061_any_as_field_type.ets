class AnyPass061A {
  value: Any = 1
}

function main(): void {
  let a = new AnyPass061A()
  arktest.assertTrue(a.value == 1)
}
