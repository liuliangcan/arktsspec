class Base {}

class G<T extends Base> {}

function main(): void {
  let x: G<Base> = new G<Base>()
  arktest.assertTrue(x != null)
}
