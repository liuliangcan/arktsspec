class AnyPass056A {}

function main(): void {
  let x: Any = new AnyPass056A()
  arktest.assertTrue(x instanceof AnyPass056A)
}
