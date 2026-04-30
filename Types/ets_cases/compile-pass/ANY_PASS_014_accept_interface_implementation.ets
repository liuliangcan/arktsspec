interface AnyPass014I {
  a: int
}

class AnyPass014A implements AnyPass014I {
  a: int = 1
}

function main(): void {
  let x: Any = new AnyPass014A()
  arktest.assertTrue((x as AnyPass014A).a == 1)
}
