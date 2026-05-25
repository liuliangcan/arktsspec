export class ExportTypePass005Class {
  private raw: int = 5

  get value(): int {
    return this.raw
  }

  set value(v: int) {
    this.raw = v
  }
}

function main(): void {
  let v: ExportTypePass005Class = new ExportTypePass005Class()
  arktest.assertEQ(v.value, 5)
  v.value = 50
  arktest.assertEQ(v.value, 50)
}
