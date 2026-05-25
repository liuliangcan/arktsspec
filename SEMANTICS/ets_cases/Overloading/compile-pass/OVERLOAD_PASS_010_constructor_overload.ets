class OverloadPass010Box {
  value: string

  constructor() {
    this.value = 'empty'
  }

  constructor(p: int) {
    this.value = 'int:' + p.toString()
  }
}

function main(): void {
  arktest.assertEQ(new OverloadPass010Box().value, 'empty')
  arktest.assertEQ(new OverloadPass010Box(10).value, 'int:10')
}
