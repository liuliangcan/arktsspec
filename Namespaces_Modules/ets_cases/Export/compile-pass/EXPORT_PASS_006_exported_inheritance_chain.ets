export class ExportPass006Base {
  value(): int {
    return 6
  }
}

export interface ExportPass006Interface {
  value(): int
}

export class ExportPass006Derived extends ExportPass006Base implements ExportPass006Interface {
  extra(): int {
    return 60
  }
}

function main(): void {
  let v: ExportPass006Interface = new ExportPass006Derived()
  arktest.assertEQ(v.value(), 6)
}
