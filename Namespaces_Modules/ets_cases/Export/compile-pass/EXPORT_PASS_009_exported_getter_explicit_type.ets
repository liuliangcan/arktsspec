export class ExportPass009Value {
  private raw: int = 9

  get value(): int {
    return this.raw
  }
}

function main(): void {
  let v: ExportPass009Value = new ExportPass009Value()
  arktest.assertEQ(v.value, 9)
}
