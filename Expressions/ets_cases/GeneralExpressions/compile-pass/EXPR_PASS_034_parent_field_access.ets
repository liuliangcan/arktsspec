class Parent_34 {
  protected value: number = 10
}
class Child_34 extends Parent_34 {
  getValue(): number {
    return this.value
  }
}
function main(): void {
  let c = new Child_34()
  arktest.assertTrue(c.getValue() == 10)
}
