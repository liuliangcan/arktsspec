class ExportFail009HiddenType {
  value: int = 9
}

// @expect-error: ESE1236581 Type 'ExportFail009HiddenType' used in export declaration(s) is not exported.
export class ExportFail009Box<T extends ExportFail009HiddenType> {
  value: T

  constructor(value: T) {
    this.value = value
  }
}
