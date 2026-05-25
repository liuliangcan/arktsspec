class ExportFail019HiddenType {
  value: int = 19
}

export class ExportFail019PublicClass {
  // @expect-error: ESE1236581 Type 'ExportFail019HiddenType' used in export declaration(s) is not exported.
  protected create(): ExportFail019HiddenType {
    return new ExportFail019HiddenType()
  }
}
