class AnyPass013A {}

function main(): void {
  let x: Any = new AnyPass013A()
  arktest.assertTrue(x instanceof AnyPass013A)
}
