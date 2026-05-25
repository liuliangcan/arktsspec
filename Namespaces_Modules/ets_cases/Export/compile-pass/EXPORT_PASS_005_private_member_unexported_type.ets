class ExportPass005HiddenType {
  value: int = 5
}

export class ExportPass005PublicClass {
  private hidden: ExportPass005HiddenType = new ExportPass005HiddenType()

  public value(): int {
    return 5
  }
}

function main(): void {
  let v: ExportPass005PublicClass = new ExportPass005PublicClass()
  arktest.assertEQ(v.value(), 5)
}
