class ExportFail018HiddenType {
  value: int = 18
}

export class ExportFail018PublicClass {
  // @expect-error: ESE1236581 Type 'ExportFail018HiddenType' used in export declaration(s) is not exported.
  public value: ExportFail018HiddenType = new ExportFail018HiddenType()
}
