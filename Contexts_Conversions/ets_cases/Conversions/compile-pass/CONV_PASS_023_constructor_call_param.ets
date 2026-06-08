class Container {
  val: long = 0

  constructor(v: long) {
    this.val = v
  }
}

function main(): void {
  let i: int = 10
  let c = new Container(i)
  arktest.assertTrue(c.val == 10)
}
