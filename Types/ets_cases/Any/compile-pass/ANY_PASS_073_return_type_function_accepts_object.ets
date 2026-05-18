type R = ReturnType<Function>

class AnyPass073A {}

function main(): void {
  let x: R = new AnyPass073A()
  arktest.assertTrue(x instanceof AnyPass073A)
}
