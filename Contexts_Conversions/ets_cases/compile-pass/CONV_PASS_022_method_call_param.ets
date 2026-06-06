class ConvParamBox {
  value: long = 0
  constructor(v: long) {
    this.value = v
  }
}

function main(): void {
  let b: int = 42
  let box = new ConvParamBox(b)
  arktest.assertTrue(box.value == 42)
}
