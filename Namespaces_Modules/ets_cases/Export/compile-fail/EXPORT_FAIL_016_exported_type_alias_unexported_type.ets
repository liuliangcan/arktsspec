class ExportFail016HiddenType {
  value: int = 16
}

// @expect-error: ESE1236581 Type 'ExportFail016HiddenType' used in export declaration(s) is not exported.
export type ExportFail016Alias = ExportFail016HiddenType
